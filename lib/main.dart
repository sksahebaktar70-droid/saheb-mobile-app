import 'package:flutter/material.dart';

void main() => runApp(const SahebMobileApp());

class SahebMobileApp extends StatefulWidget {
  const SahebMobileApp({super.key});

  @override
  State<SahebMobileApp> createState() => _SahebMobileAppState();
}

class _SahebMobileAppState extends State<SahebMobileApp> {
  bool bengali = true;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Saheb Mobile',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF123B68),
          primary: const Color(0xFF123B68),
          secondary: const Color(0xFFD6A84F),
          surface: const Color(0xFFF7F8FA),
        ),
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF123B68),
          foregroundColor: Colors.white,
          centerTitle: false,
        ),
      ),
      home: HomePage(
        bengali: bengali,
        onLanguageChanged: (value) => setState(() => bengali = value),
      ),
    );
  }
}

class HomePage extends StatefulWidget {
  final bool bengali;
  final ValueChanged<bool> onLanguageChanged;
  const HomePage({super.key, required this.bengali, required this.onLanguageChanged});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int selectedTab = 0;

  String t(String bn, String en) => widget.bengali ? bn : en;

  @override
  Widget build(BuildContext context) {
    final pages = [
      _homeContent(context),
      _repairContent(context),
      _shopContent(context),
      _profileContent(context),
    ];
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('SAHEB MOBILE', style: TextStyle(fontWeight: FontWeight.w800, letterSpacing: 1.1)),
            Text('Repairing and Electronics', style: TextStyle(fontSize: 11, color: Colors.white70)),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => widget.onLanguageChanged(!widget.bengali),
            child: Text(widget.bengali ? 'EN' : 'বাংলা',
                style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: pages[selectedTab],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedTab,
        onDestinationSelected: (i) => setState(() => selectedTab = i),
        destinations: [
          NavigationDestination(icon: const Icon(Icons.home_outlined), label: t('হোম', 'Home')),
          NavigationDestination(icon: const Icon(Icons.build_outlined), label: t('রিপেয়ার', 'Repair')),
          NavigationDestination(icon: const Icon(Icons.shopping_bag_outlined), label: t('শপ', 'Shop')),
          NavigationDestination(icon: const Icon(Icons.person_outline), label: t('প্রোফাইল', 'Profile')),
        ],
      ),
    );
  }

  Widget _homeContent(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(16),
      children: [
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(22),
            gradient: const LinearGradient(
              colors: [Color(0xFF123B68), Color(0xFF1D5B91)],
              begin: Alignment.topLeft, end: Alignment.bottomRight,
            ),
          ),
          child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
            Text(t('আপনার বিশ্বস্ত মোবাইল পার্টনার', 'Your trusted mobile partner'),
                style: const TextStyle(color: Colors.white70, fontSize: 13)),
            const SizedBox(height: 10),
            Text(t('কেনাকাটা ও সার্ভিস—এক জায়গায়', 'Shopping & service, all in one place'),
                style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: const Color(0xFFD6A84F), foregroundColor: Colors.black87),
              onPressed: () => setState(() => selectedTab = 1),
              child: Text(t('রিপেয়ার বুক করুন', 'Book a repair')),
            ),
          ]),
        ),
        const SizedBox(height: 22),
        Text(t('আমাদের পরিষেবা', 'Our services'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 12),
        GridView.count(
          crossAxisCount: 2, shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.35,
          children: [
            _serviceCard(Icons.phone_android, t('মোবাইল ফোন', 'Mobile phones'), '01'),
            _serviceCard(Icons.headphones, t('অ্যাক্সেসরিজ', 'Accessories'), '02'),
            _serviceCard(Icons.build, t('রিপেয়ার সার্ভিস', 'Repair service'), '03'),
            _serviceCard(Icons.watch, t('স্মার্ট ওয়াচ', 'Smart watches'), '04'),
          ],
        ),
        const SizedBox(height: 22),
        Text(t('জনপ্রিয় পণ্য', 'Popular products'), style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
        const SizedBox(height: 10),
        _productTile('Wireless Earbuds', '₹999', Icons.earbuds),
        _productTile('Fast Charger 25W', '₹499', Icons.battery_charging_full),
        _productTile('Smart Watch', '₹1,499', Icons.watch),
        const SizedBox(height: 20),
        const Center(child: Text('Saheb Mobile Repairing and Electronics', style: TextStyle(color: Colors.black54, fontSize: 12))),
      ],
    );
  }

  Widget _serviceCard(IconData icon, String label, String number) => Container(
    padding: const EdgeInsets.all(14),
    decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16),
      border: Border.all(color: const Color(0xFFE7EAF0))),
    child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
      Icon(icon, color: const Color(0xFF123B68), size: 28),
      const SizedBox(height: 9),
      Text(label, style: const TextStyle(fontWeight: FontWeight.w700)),
      Text(number, style: const TextStyle(color: Color(0xFFD6A84F), fontSize: 11)),
    ]),
  );

  Widget _productTile(String name, String price, IconData icon) => Card(
    elevation: 0, color: Colors.white, child: ListTile(
      leading: CircleAvatar(backgroundColor: const Color(0xFFEAF0F7), child: Icon(icon, color: const Color(0xFF123B68))),
      title: Text(name, style: const TextStyle(fontWeight: FontWeight.w600)),
      trailing: Text(price, style: const TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF123B68))),
    ),
  );

  Widget _repairContent(BuildContext context) {
    final name = TextEditingController();
    final phone = TextEditingController();
    final model = TextEditingController();
    final issue = TextEditingController();
    return ListView(padding: const EdgeInsets.all(18), children: [
      Text(t('রিপেয়ার বুকিং', 'Repair booking'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
      const SizedBox(height: 6),
      Text(t('আপনার ফোনের সমস্যা জানান। আমাদের টিম যোগাযোগ করবে।', 'Tell us what is wrong with your phone. Our team will contact you.'),
          style: const TextStyle(color: Colors.black54)),
      const SizedBox(height: 20),
      _field(name, t('আপনার নাম', 'Your name')),
      _field(phone, t('মোবাইল নম্বর', 'Mobile number'), keyboard: TextInputType.phone),
      _field(model, t('ফোনের মডেল', 'Phone model')),
      _field(issue, t('সমস্যার বিবরণ', 'Describe the issue'), lines: 3),
      const SizedBox(height: 12),
      FilledButton(
        onPressed: () => showDialog(context: context, builder: (_) => AlertDialog(
          title: Text(t('ডেমো বুকিং', 'Demo booking')),
          content: Text(t('এটি এখন নমুনা ফর্ম। অনলাইন বুকিং চালু করতে ডেটাবেস ও WhatsApp সংযোগ করতে হবে।', 'This is a demo form. Database and WhatsApp integration are needed to enable live booking.')),
          actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text('OK'))],
        )),
        child: Text(t('বুকিং জমা দিন', 'Submit booking')),
      ),
    ]);
  }

  Widget _field(TextEditingController c, String label, {TextInputType keyboard = TextInputType.text, int lines = 1}) =>
    Padding(padding: const EdgeInsets.only(bottom: 12), child: TextField(
      controller: c, keyboardType: keyboard, maxLines: lines,
      decoration: InputDecoration(labelText: label, filled: true, fillColor: Colors.white,
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(13), borderSide: BorderSide.none)),
    ));

  Widget _shopContent(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    Text(t('অনলাইন শপ', 'Online shop'), style: const TextStyle(fontSize: 23, fontWeight: FontWeight.bold)),
    const SizedBox(height: 8),
    Text(t('ক্যাটাগরি', 'Categories'), style: const TextStyle(fontWeight: FontWeight.bold)),
    for (final item in [
      ['Mobile Phones', 'মোবাইল ফোন', Icons.phone_android],
      ['Mobile Accessories', 'মোবাইল অ্যাক্সেসরিজ', Icons.headphones],
      ['Used Phones', 'পুরনো মোবাইল', Icons.phone_iphone],
      ['Smart Watches', 'স্মার্ট ওয়াচ', Icons.watch],
      ['Headphone / Earphone', 'হেডফোন / ইয়ারফোন', Icons.headphones],
      ['Other Electronics', 'অন্যান্য ইলেকট্রনিক্স', Icons.devices],
    ])
      Card(elevation: 0, color: Colors.white, child: ListTile(
        leading: Icon(item[2] as IconData, color: const Color(0xFF123B68)),
        title: Text(widget.bengali ? item[1] as String : item[0] as String),
        trailing: const Icon(Icons.chevron_right),
      )),
    const SizedBox(height: 8),
    Text(t('এখানে এখন নমুনা ক্যাটাগরি আছে। পণ্য যোগ করতে অ্যাডমিন প্যানেল যুক্ত করা হবে।',
        'Sample categories are shown. Product management will be added with the admin panel.'),
        style: const TextStyle(color: Colors.black54)),
  ]);

  Widget _profileContent(BuildContext context) => ListView(padding: const EdgeInsets.all(16), children: [
    const CircleAvatar(radius: 38, backgroundColor: Color(0xFFEAF0F7), child: Icon(Icons.person, size: 42, color: Color(0xFF123B68))),
    const SizedBox(height: 12),
    const Center(child: Text('Guest User', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold))),
    const SizedBox(height: 20),
    for (final item in [
      [Icons.receipt_long, t('আমার অর্ডার', 'My orders')],
      [Icons.build_circle_outlined, t('রিপেয়ার ইতিহাস', 'Repair history')],
      [Icons.support_agent, t('সাপোর্ট', 'Support')],
      [Icons.language, t('ভাষা পরিবর্তন', 'Change language')],
    ])
      Card(elevation: 0, color: Colors.white, child: ListTile(
        leading: Icon(item[0] as IconData, color: const Color(0xFF123B68)),
        title: Text(item[1] as String),
        trailing: const Icon(Icons.chevron_right),
        onTap: item[0] == Icons.language ? () => widget.onLanguageChanged(!widget.bengali) : null,
      )),
  ]);
}
