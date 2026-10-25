import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Abdiqafar Profile',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
      ),
      home: const ProfileScreen(),
    );
  }
}

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  static const Color primaryBlue = Color(0xFF1976F3);

  static const String email = 'tawakalismaaiil@gmail.com';
  static const String phone = '+252906208856';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F6FD),

      appBar: AppBar(
        backgroundColor: primaryBlue,
        foregroundColor: Colors.white,
        elevation: 2,
        title: const Text(
          'My Profile',
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        actions: [
          PopupMenuButton<String>(
            onSelected: (value) {
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(
                  content: Text(
                    value == 'edit'
                        ? 'Edit Profile selected'
                        : 'Settings selected',
                  ),
                ),
              );
            },
            itemBuilder: (context) => const [
              PopupMenuItem(
                value: 'edit',
                child: Text('Edit Profile'),
              ),
              PopupMenuItem(
                value: 'settings',
                child: Text('Settings'),
              ),
            ],
          ),
        ],
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),

          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                maxWidth: 650,
              ),

              child: Container(
                width: double.infinity,

                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.blue.withValues(alpha: 0.08),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),

                child: Column(
                  children: [
                    // Profile Cover
                    SizedBox(
                      height: 220,

                      child: Stack(
                        clipBehavior: Clip.none,

                        children: [
                          ClipRRect(
                            borderRadius:
                            const BorderRadius.vertical(
                              top: Radius.circular(25),
                            ),

                            child: Container(
                              width: double.infinity,

                              decoration: const BoxDecoration(
                                gradient: LinearGradient(
                                  colors: [
                                    Color(0xFF1269D3),
                                    Color(0xFF3998F7),
                                  ],
                                  begin: Alignment.topLeft,
                                  end: Alignment.bottomRight,
                                ),
                              ),

                              child: Stack(
                                children: [
                                  Positioned(
                                    top: -75,
                                    right: -35,
                                    child: CircleDecoration(
                                      size: 230,
                                    ),
                                  ),

                                  Positioned(
                                    bottom: -150,
                                    left: -60,
                                    child: CircleDecoration(
                                      size: 280,
                                    ),
                                  ),

                                  const Positioned(
                                    top: 28,
                                    left: 24,
                                    child: Text(
                                      'WELCOME TO MY PROFILE',
                                      style: TextStyle(
                                        color: Colors.white,
                                        letterSpacing: 1.4,
                                        fontSize: 13,
                                        fontWeight:
                                        FontWeight.w600,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Profile Picture
                          Positioned(
                            bottom: -65,
                            left: 0,
                            right: 0,

                            child: Center(
                              child: Container(
                                width: 165,
                                height: 165,
                                padding:
                                const EdgeInsets.all(5),

                                decoration: const BoxDecoration(
                                  color: Colors.white,
                                  shape: BoxShape.circle,
                                ),

                                child: ClipOval(
                                  child: Image.asset(
                                    'assets/profile.jpg',
                                    fit: BoxFit.cover,

                                    errorBuilder:
                                        (context, error,
                                        stackTrace) {
                                      return Container(
                                        color: Colors.blue.shade50,

                                        child: const Icon(
                                          Icons.person,
                                          size: 90,
                                          color: primaryBlue,
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 80),

                    // Name
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 16),

                      child: Text(
                        'Abdiqafar Ismaaiil Daud',
                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 29,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF101B3C),
                        ),
                      ),
                    ),

                    const SizedBox(height: 8),

                    // Profession
                    const Text(
                      'Programming Languages',
                      textAlign: TextAlign.center,

                      style: TextStyle(
                        fontSize: 19,
                        fontWeight: FontWeight.w500,
                        color: Color(0xFF586782),
                      ),
                    ),

                    const SizedBox(height: 18),

                    // Description
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 24),

                      child: Text(
                        'I am interested in programming and '
                            'building useful digital experiences.',

                        textAlign: TextAlign.center,

                        style: TextStyle(
                          fontSize: 16,
                          height: 1.6,
                          color: Color(0xFF65728D),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Contact Information
                    const Padding(
                      padding:
                      EdgeInsets.symmetric(horizontal: 22),

                      child: Column(
                        children: [
                          ProfileDetail(
                            icon: Icons.email_outlined,
                            label: 'Email',
                            value: email,
                            backgroundColor:
                            Color(0xFFE4F0FF),
                            iconColor: Color(0xFF1681F8),
                          ),

                          SizedBox(height: 20),

                          ProfileDetail(
                            icon: Icons.phone_outlined,
                            label: 'Phone',
                            value: phone,
                            backgroundColor:
                            Color(0xFFE3F9E4),
                            iconColor: Color(0xFF149447),
                          ),

                          SizedBox(height: 20),

                          ProfileDetail(
                            icon: Icons.code,
                            label: 'Interest',
                            value: 'Programming Languages',
                            backgroundColor:
                            Color(0xFFF0E8FF),
                            iconColor: Color(0xFF6951B7),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(height: 28),

                    // Contact Button
                    Padding(
                      padding:
                      const EdgeInsets.symmetric(
                        horizontal: 22,
                      ),

                      child: SizedBox(
                        width: double.infinity,
                        height: 58,

                        child: ElevatedButton.icon(
                          onPressed: () {
                            showDialog(
                              context: context,

                              builder: (context) {
                                return AlertDialog(
                                  title: const Text(
                                    'Contact Abdiqafar',
                                  ),

                                  content: const SelectableText(
                                    'Email: $email\n'
                                        'Phone: $phone',
                                  ),

                                  actions: [
                                    TextButton(
                                      onPressed: () {
                                        Navigator.pop(context);
                                      },

                                      child: const Text('Close'),
                                    ),
                                  ],
                                );
                              },
                            );
                          },

                          icon: const Icon(
                            Icons.chat_outlined,
                            size: 24,
                          ),

                          label: const Text(
                            'Contact Me',

                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.w600,
                            ),
                          ),

                          style: ElevatedButton.styleFrom(
                            backgroundColor: primaryBlue,
                            foregroundColor: Colors.white,
                            elevation: 3,

                            shape: RoundedRectangleBorder(
                              borderRadius:
                              BorderRadius.circular(16),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 28),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// Decorative Circles
class CircleDecoration extends StatelessWidget {
  final double size;

  const CircleDecoration({
    super.key,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,

      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        shape: BoxShape.circle,
      ),
    );
  }
}

// Profile Details
class ProfileDetail extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color backgroundColor;
  final Color iconColor;

  const ProfileDetail({
    super.key,
    required this.icon,
    required this.label,
    required this.value,
    required this.backgroundColor,
    required this.iconColor,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          width: 58,
          height: 58,

          decoration: BoxDecoration(
            color: backgroundColor,
            shape: BoxShape.circle,
          ),

          child: Icon(
            icon,
            size: 28,
            color: iconColor,
          ),
        ),

        const SizedBox(width: 16),

        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,

            children: [
              Text(
                label,

                style: const TextStyle(
                  fontSize: 14,
                  color: Color(0xFF60708C),
                ),
              ),

              const SizedBox(height: 4),

              Text(
                value,

                style: const TextStyle(
                  fontSize: 16,
                  color: Color(0xFF101B3C),
                  fontWeight: FontWeight.w500,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}