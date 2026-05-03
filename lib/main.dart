import 'package:flutter/material.dart';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const MyApp());
}

class AppColors {
  static const navy = Color(0xFF1F2A44);
  static const softBlue = Color(0xFFDDEAF6);
  static const softCream = Color(0xFFFFF7EC);
  static const softPink = Color(0xFFF4DDE4);
  static const card = Color(0xFFFDFDFD);
  static const text = Color(0xFF263238);
  static const muted = Color(0xFF607D8B);
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: ProfilePage(),
    );
  }
}

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> openLink(String url) async {
    final Uri uri = Uri.parse(url);

    if (!await launchUrl(uri, mode: LaunchMode.externalApplication)) {
      throw Exception("Could not open $url");
    }
  }

  void showInfo(
    BuildContext context,
    String title,
    String value,
    IconData icon,
  ) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: Row(
            children: [
              Icon(icon, color: AppColors.navy),
              const SizedBox(width: 10),
              Text(title),
            ],
          ),
          content: Text(value),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Close",
                style: TextStyle(color: AppColors.navy),
              ),
            ),
          ],
        );
      },
    );
  }

  void showLinkInfo(BuildContext context, String url) {
    showDialog(
      context: context,
      builder: (context) {
        return AlertDialog(
          backgroundColor: AppColors.card,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(22),
          ),
          title: const Row(
            children: [
              Icon(Icons.link, color: AppColors.navy),
              SizedBox(width: 10),
              Text("Social Link"),
            ],
          ),
          content: InkWell(
            onTap: () {
              Navigator.pop(context);
              openLink(url);
            },
            child: Text(
              url,
              style: const TextStyle(
                color: Colors.blue,
                decoration: TextDecoration.underline,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text(
                "Close",
                style: TextStyle(color: AppColors.navy),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                openLink(url);
              },
              child: const Text(
                "Open Link",
                style: TextStyle(color: AppColors.navy),
              ),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    const String instagramLink = "https://www.instagram.com/zulhilmiyusof_";

    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              AppColors.softBlue,
              AppColors.softCream,
              AppColors.softPink,
            ],
          ),
        ),
        child: SafeArea(
          child: LayoutBuilder(
            builder: (context, constraints) {
              final bool isWide = constraints.maxWidth >= 700;

              return Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(18),
                  child: Container(
                    width: double.infinity,
                    constraints: BoxConstraints(
                      maxWidth: isWide ? 1050 : 430,
                      minHeight: isWide
                          ? constraints.maxHeight * 0.84
                          : constraints.maxHeight * 0.88,
                    ),
                    padding: EdgeInsets.all(isWide ? 42 : 24),
                    decoration: BoxDecoration(
                      color: AppColors.card.withValues(alpha: 0.88),
                      borderRadius: BorderRadius.circular(32),
                      border: Border.all(color: Colors.white, width: 1.4),
                      boxShadow: [
                        BoxShadow(
                          color: AppColors.navy.withValues(alpha: 0.15),
                          blurRadius: 30,
                          offset: const Offset(0, 16),
                        ),
                      ],
                    ),
                    child: isWide
                        ? Row(
                            children: [
                              const Expanded(
                                flex: 4,
                                child: ProfileIntro(
                                  imageSize: 210,
                                  nameSize: 34,
                                ),
                              ),
                              Container(
                                width: 1,
                                height: 360,
                                color: AppColors.navy.withValues(alpha: 0.12),
                              ),
                              const SizedBox(width: 42),
                              Expanded(
                                flex: 5,
                                child: ProfileDetails(
                                  onEmailTap: () {
                                    showInfo(
                                      context,
                                      "Email",
                                      "zulhilmiyusof03@gmail.com",
                                      Icons.email,
                                    );
                                  },
                                  onPhoneTap: () {
                                    showInfo(
                                      context,
                                      "Contact",
                                      "+60 11-7264 8419",
                                      Icons.phone,
                                    );
                                  },
                                  onLinkTap: () {
                                    showLinkInfo(context, instagramLink);
                                  },
                                ),
                              ),
                            ],
                          )
                        : Column(
                            children: [
                              const ProfileIntro(imageSize: 150, nameSize: 26),
                              const SizedBox(height: 28),
                              ProfileDetails(
                                onEmailTap: () {
                                  showInfo(
                                    context,
                                    "Email",
                                    "zulhilmiyusof03@gmail.com",
                                    Icons.email,
                                  );
                                },
                                onPhoneTap: () {
                                  showInfo(
                                    context,
                                    "Contact",
                                    "+60 11-7264 8419",
                                    Icons.phone,
                                  );
                                },
                                onLinkTap: () {
                                  showLinkInfo(context, instagramLink);
                                },
                              ),
                            ],
                          ),
                  ),
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

class ProfileIntro extends StatelessWidget {
  final double imageSize;
  final double nameSize;

  const ProfileIntro({
    super.key,
    required this.imageSize,
    required this.nameSize,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Container(
          width: imageSize,
          height: imageSize,
          padding: const EdgeInsets.all(7),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: Colors.white,
            border: Border.all(color: AppColors.navy.withValues(alpha: 0.16)),
            boxShadow: [
              BoxShadow(
                color: AppColors.navy.withValues(alpha: 0.18),
                blurRadius: 22,
                offset: const Offset(0, 12),
              ),
            ],
          ),
          child: ClipOval(
            child: Image.asset('assets/images/zul.jpg', fit: BoxFit.cover),
          ),
        ),
        const SizedBox(height: 24),
        Text(
          "Muhammad Zulhilmi",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.navy,
            fontSize: nameSize,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          "Degree Student | Software Engineer",
          textAlign: TextAlign.center,
          style: TextStyle(
            color: AppColors.muted,
            fontSize: 16,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class ProfileDetails extends StatelessWidget {
  final VoidCallback onEmailTap;
  final VoidCallback onPhoneTap;
  final VoidCallback onLinkTap;

  const ProfileDetails({
    super.key,
    required this.onEmailTap,
    required this.onPhoneTap,
    required this.onLinkTap,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const InfoRow(icon: Icons.location_on, text: "Malacca, Malaysia"),
        const SizedBox(height: 10),
        const InfoRow(icon: Icons.cake, text: "19 June 2003"),
        const SizedBox(height: 10),
        const InfoRow(
          icon: Icons.school,
          text: "Student in Sultan Idris Education University (UPSI)",
        ),

        const SizedBox(height: 28),
        const SectionTitle(text: "Profile Summary"),
        const SizedBox(height: 8),
        const Text(
          "A motivated student with an interest in mobile application development, user interface design, and continuous learning. I aim to build clean, practical, and user-friendly digital experiences.",
          style: TextStyle(color: AppColors.text, height: 1.5, fontSize: 15.5),
        ),

        const SizedBox(height: 24),
        const SectionTitle(text: "Skills"),
        const SizedBox(height: 10),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: const [
            SkillChip(text: "Java"),
            SkillChip(text: "Flutter"),
            SkillChip(text: "UI Design"),
            SkillChip(text: "Mobile Apps"),
          ],
        ),

        const SizedBox(height: 30),
        Row(
          children: [
            IconCircle(icon: Icons.email, onTap: onEmailTap),
            const SizedBox(width: 16),
            IconCircle(icon: Icons.phone, onTap: onPhoneTap),
            const SizedBox(width: 16),
            IconCircle(icon: Icons.link, onTap: onLinkTap),
          ],
        ),
      ],
    );
  }
}

class SectionTitle extends StatelessWidget {
  final String text;

  const SectionTitle({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Text(
      text,
      style: const TextStyle(
        color: AppColors.navy,
        fontSize: 18,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}

class InfoRow extends StatelessWidget {
  final IconData icon;
  final String text;

  const InfoRow({super.key, required this.icon, required this.text});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(icon, size: 19, color: AppColors.navy),
        const SizedBox(width: 9),
        Expanded(
          child: Text(
            text,
            style: const TextStyle(color: AppColors.text, fontSize: 15.5),
          ),
        ),
      ],
    );
  }
}

class IconCircle extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const IconCircle({super.key, required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(40),
      child: Container(
        padding: const EdgeInsets.all(15),
        decoration: const BoxDecoration(
          shape: BoxShape.circle,
          color: AppColors.navy,
        ),
        child: Icon(icon, color: Colors.white, size: 21),
      ),
    );
  }
}

class SkillChip extends StatelessWidget {
  final String text;

  const SkillChip({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 8),
      decoration: BoxDecoration(
        color: AppColors.softBlue,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.navy.withValues(alpha: 0.10)),
      ),
      child: Text(
        text,
        style: const TextStyle(
          color: AppColors.navy,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }
}
