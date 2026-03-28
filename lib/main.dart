// ignore_for_file: library_private_types_in_public_api, use_key_in_widget_constructors

import 'package:flutter/material.dart';
import 'dart:async';
import 'dart:math';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tugas Flutter',
      debugShowCheckedModeBanner: false,
      home: LoginPage(),
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Color(0xffF1F8F4),
        colorScheme: ColorScheme.fromSeed(seedColor: Color(0xff7FB77E)),
        appBarTheme: AppBarTheme(
          backgroundColor: Color(0xff7FB77E),
          foregroundColor: Colors.white,
          centerTitle: true,
        ),
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: Color(0xff9ED2A0),
            foregroundColor: Colors.black87,
            padding: EdgeInsets.symmetric(vertical: 12, horizontal: 20),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(14),
            ),
          ),
        ),
        inputDecorationTheme: InputDecorationTheme(
          filled: true,
          fillColor: Colors.white,
          border: OutlineInputBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }
}

class LoginPage extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final userController = TextEditingController();
  final passController = TextEditingController();
  void login() {
    if (userController.text == "tugas2" && passController.text == "tugas2") {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (context) => MenuPage()),
      );
    } else {
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text("Username atau Password salah")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Login")),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(25),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "Login Sistem",
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.green[800],
                  ),
                ),
                SizedBox(height: 20),
                TextField(
                  controller: userController,
                  decoration: InputDecoration(labelText: "Username"),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: passController,
                  obscureText: true,
                  decoration: InputDecoration(labelText: "Password"),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: login, child: Text("Login")),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class MenuPage extends StatelessWidget {
  Widget tombolMenu(BuildContext context, String judul, Widget halaman) {
    return Padding(
      padding: EdgeInsets.only(bottom: 12),
      child: SizedBox(
        width: 260,
        child: ElevatedButton(
          child: Text(judul, style: TextStyle(fontSize: 16)),
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => halaman),
            );
          },
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Menu Utama")),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            tombolMenu(context, "Data Kelompok", DataKelompok()),
            tombolMenu(context, "Penjumlahan & Pengurangan", HitungPage()),
            tombolMenu(context, "Cek Bilangan", CekBilangan()),
            tombolMenu(context, "Jumlah Total Angka", TotalPage()),
            tombolMenu(context, "Stopwatch", StopwatchPage()),
            tombolMenu(context, "Piramida", PiramidaPage()),
            tombolMenu(context, "Kalender", KalenderPage()),
          ],
        ),
      ),
    );
  }
}

class DataKelompok extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Data Kelompok"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
      body: Center(
        child: Card(
          elevation: 5,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text("1. Yolanda Aisha Hs (123210182)"),
                Text("2. Mahmud Hidayatul Malik (123220025)"),
                Text("3. Fidian Rafif Bimasakti (123220206)"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class HitungPage extends StatefulWidget {
  @override
  _HitungPageState createState() => _HitungPageState();
}

class _HitungPageState extends State<HitungPage> {
  final a = TextEditingController();
  final b = TextEditingController();
  int hasilTambah = 0;
  int hasilKurang = 0;
  void hitung() {
    int x = int.tryParse(a.text) ?? 0;
    int y = int.tryParse(b.text) ?? 0;
    setState(() {
      hasilTambah = x + y;
      hasilKurang = x - y;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Penjumlahan & Pengurangan"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: a,
                  decoration: InputDecoration(labelText: "Angka 1"),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: b,
                  decoration: InputDecoration(labelText: "Angka 2"),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: hitung, child: Text("Hitung")),
                SizedBox(height: 20),
                Text("Tambah = $hasilTambah"),
                Text("Kurang = $hasilKurang"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class CekBilangan extends StatefulWidget {
  @override
  _CekBilanganState createState() => _CekBilanganState();
}

class _CekBilanganState extends State<CekBilangan> {
  final angka = TextEditingController();
  String hasil = "";
  void cek() {
    int n = int.tryParse(angka.text) ?? 0;
    bool prima = true;
    if (n <= 1) prima = false;
    for (int i = 2; i <= sqrt(n); i++) {
      if (n % i == 0) {
        prima = false;
        break;
      }
    }
    setState(() {
      hasil = n % 2 == 0 ? "Genap" : "Ganjil";
      hasil += prima ? " & Prima" : " & Bukan Prima";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Cek Bilangan"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: angka,
                  decoration: InputDecoration(labelText: "Masukkan angka"),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: cek, child: Text("Cek")),
                SizedBox(height: 20),
                Text(hasil),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class TotalPage extends StatefulWidget {
  @override
  _TotalPageState createState() => _TotalPageState();
}

class _TotalPageState extends State<TotalPage> {
  final angka = TextEditingController();
  int total = 0;
  void hitung() {
    List<String> data = angka.text.split(" ");
    int sum = 0;
    for (var i in data) {
      sum += int.parse(i);
    }
    setState(() {
      total = sum;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Jumlah Total"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: angka,
                  decoration: InputDecoration(
                    labelText: "Masukkan angka dipisah spasi",
                  ),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: hitung, child: Text("Hitung")),
                SizedBox(height: 20),
                Text("Total = $total"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class StopwatchPage extends StatefulWidget {
  @override
  _StopwatchPageState createState() => _StopwatchPageState();
}

class _StopwatchPageState extends State<StopwatchPage> {
  int detik = 0;
  Timer? timer;
  void mulai() {
    timer?.cancel();
    timer = Timer.periodic(Duration(seconds: 1), (t) {
      setState(() {
        detik++;
      });
    });
  }

  void stop() {
    timer?.cancel();
  }

  void reset() {
    timer?.cancel();
    setState(() {
      detik = 0;
    });
  }

  @override
  void dispose() {
    timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    int menit = detik ~/ 60;
    int sisaDetik = detik % 60;
    return Scaffold(
      appBar: AppBar(
        title: Text("Stopwatch"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              "${menit.toString().padLeft(2, '0')} : ${sisaDetik.toString().padLeft(2, '0')}",
              style: TextStyle(fontSize: 40, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 20),
            ElevatedButton(onPressed: mulai, child: Text("Start")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: stop, child: Text("Stop")),
            SizedBox(height: 10),
            ElevatedButton(onPressed: reset, child: Text("Reset")),
          ],
        ),
      ),
    );
  }
}

class PiramidaPage extends StatefulWidget {
  @override
  _PiramidaPageState createState() => _PiramidaPageState();
}

class _PiramidaPageState extends State<PiramidaPage> {
  final alas = TextEditingController();
  final tinggi = TextEditingController();
  double volume = 0;
  void hitung() {
    double a = double.parse(alas.text);
    double t = double.parse(tinggi.text);
    setState(() {
      volume = (1 / 3) * a * t;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Volume Piramida"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                TextField(
                  controller: alas,
                  decoration: InputDecoration(labelText: "Luas Alas"),
                ),
                SizedBox(height: 15),
                TextField(
                  controller: tinggi,
                  decoration: InputDecoration(labelText: "Tinggi"),
                ),
                SizedBox(height: 20),
                ElevatedButton(onPressed: hitung, child: Text("Hitung")),
                SizedBox(height: 20),
                Text("Volume = $volume"),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class KalenderPage extends StatefulWidget {
  @override
  _KalenderPageState createState() => _KalenderPageState();
}

class _KalenderPageState extends State<KalenderPage> {
  DateTime? selectedDate;
  TimeOfDay? selectedTime;
  String hasil = "";

  Future<void> pilihTanggal(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: DateTime.now(),
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );

    if (picked != null) {
      setState(() {
        selectedDate = picked;
        hasil = "";
      });
    }
  }

  Future<void> pilihJam(BuildContext context) async {
    final TimeOfDay? picked = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
    );

    if (picked != null) {
      setState(() {
        selectedTime = picked;
      });
    }
  }

//hari & weton
  void konversiHariWeton() {
    if (selectedDate == null) return;

    List<String> hari = [
      "Minggu",
      "Senin",
      "Selasa",
      "Rabu",
      "Kamis",
      "Jumat",
      "Sabtu",
    ];

    List<String> weton = ["Legi", "Pahing", "Pon", "Wage", "Kliwon"];

    int h = selectedDate!.weekday % 7;
    int w = (selectedDate!.day + selectedDate!.month + selectedDate!.year) % 5;

    setState(() {
      hasil = "Hari: ${hari[h]}\nWeton: ${weton[w]}";
    });
  }

//tanggal lahir
  void tampilTanggalLahir() {
    if (selectedDate == null) return;

    String jam = selectedTime == null
        ? "Belum pilih jam"
        : "${selectedTime!.hour}:${selectedTime!.minute.toString().padLeft(2, '0')}";

    setState(() {
      hasil =
          "Tanggal Lahir:\n${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}\nJam: $jam";
    });
  }

 //hijriah
  void konversiHijriah() {
    if (selectedDate == null) return;

    int d = selectedDate!.day;
    int m = selectedDate!.month;
    int y = selectedDate!.year;

    if (m < 3) {
      y -= 1;
      m += 12;
    }

    int a = y ~/ 100;
    int b = 2 - a + (a ~/ 4);

    int jd =
        (365.25 * (y + 4716)).floor() +
        (30.6001 * (m + 1)).floor() +
        d +
        b -
        1524;

    int l = jd - 1948440 + 10632;
    int n = ((l - 1) / 10631).floor();
    l = l - 10631 * n + 354;
    int j =
        (((10985 - l) / 5316).floor()) * (((50 * l) / 17719).floor()) +
        ((l / 5670).floor()) * (((43 * l) / 15238).floor());
    l =
        l -
        (((30 - j) / 15).floor()) * (((17719 * j) / 50).floor()) -
        ((j / 16).floor()) * (((15238 * j) / 43).floor()) +
        29;
    int mH = (24 * l / 709).floor();
    int dH = l - (709 * mH / 24).floor();
    int yH = 30 * n + j - 30;

    List<String> bulanHijriah = [
      "Muharram",
      "Safar",
      "Rabiul Awal",
      "Rabiul Akhir",
      "Jumadil Awal",
      "Jumadil Akhir",
      "Rajab",
      "Syaban",
      "Ramadhan",
      "Syawal",
      "Dzulqaidah",
      "Dzulhijjah",
    ];

    setState(() {
      hasil = "Tanggal Hijriah:\n$dH ${bulanHijriah[mH - 1]} $yH H";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Kalender"),
        leading: IconButton(
          icon: Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: Center(
        child: Card(
          elevation: 6,
          margin: EdgeInsets.all(20),
          child: Padding(
            padding: EdgeInsets.all(25),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  selectedDate == null
                      ? "Belum pilih tanggal"
                      : "Tanggal: ${selectedDate!.day}-${selectedDate!.month}-${selectedDate!.year}",
                ),

                SizedBox(height: 20),

                ElevatedButton(
                  onPressed: () => pilihTanggal(context),
                  child: Text("Pilih Tanggal"),
                ),

                if (selectedDate != null) ...[
                  SizedBox(height: 20),

                  ElevatedButton(
                    onPressed: konversiHariWeton,
                    child: Text("Konversi Hari & Weton"),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: () => pilihJam(context),
                    child: Text("Input Jam & Menit"),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: tampilTanggalLahir,
                    child: Text("Tampilkan Tanggal Lahir"),
                  ),

                  SizedBox(height: 10),

                  ElevatedButton(
                    onPressed: konversiHijriah,
                    child: Text("Konversi Hijriah"),
                  ),
                ],

                SizedBox(height: 20),

                Text(hasil, textAlign: TextAlign.center),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
