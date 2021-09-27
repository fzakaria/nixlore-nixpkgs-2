From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/18] plasma5: 5.22.5 -> 5.22.90
Date: Mon, 27 Sep 2021 20:01:48 +0000
Message-ID: <139657.patch.a87f5dcbcd8a@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657/commits/a87f5dcbcd8a18bfe64eaf05a60fab141a009af8
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 428 ++++++++++++++++----------------
 2 files changed, 215 insertions(+), 215 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 5e9e799e2e7e..5af325b33f27 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/plasma/5.22.5/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/unstable/plasma/5.22.90/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index c90bc704237d..3fe059067abd 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/bluedevil-5.22.5.tar.xz";
-      sha256 = "01fc5zk3qh3kx8z3dpikaaidi6vg21s75kmpd9w65rj5akg98452";
-      name = "bluedevil-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/bluedevil-5.22.90.tar.xz";
+      sha256 = "0qmsi70d1xg2brwqsk8g95bf84l98v8ya1866za3bbfww261gjfm";
+      name = "bluedevil-5.22.90.tar.xz";
     };
   };
   breeze = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/breeze-5.22.5.tar.xz";
-      sha256 = "09ll0bddsbbhz7ihqcn0wbd2llbjrblgk90gp556kpy09jh4rz73";
-      name = "breeze-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/breeze-5.22.90.tar.xz";
+      sha256 = "12cl33j6nmqvdnyi9lffbqi0wbk9i9mv9awmk0mfi2c8rci7kk0n";
+      name = "breeze-5.22.90.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/breeze-grub-5.22.5.tar.xz";
-      sha256 = "1p08pmhkac3s5pccryy5s33594kr0v8z6j1hg94l419nzaqqya1v";
-      name = "breeze-grub-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/breeze-grub-5.22.90.tar.xz";
+      sha256 = "1yvmyp20mgbcrbbbaaphprphg7nmx0r10jsbcxjwcslwxlkll4cz";
+      name = "breeze-grub-5.22.90.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/breeze-gtk-5.22.5.tar.xz";
-      sha256 = "0lifs97wad9cg5hp1vdd5ag9fkcbqj3h2bkg6x5jd4f41j0x2fy2";
-      name = "breeze-gtk-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/breeze-gtk-5.22.90.tar.xz";
+      sha256 = "19p78gq8s51k277330dxdqcf78rjlh2ai8bh22h027rjkqdncbg0";
+      name = "breeze-gtk-5.22.90.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/breeze-plymouth-5.22.5.tar.xz";
-      sha256 = "1735ii7is873yz6rhcsrj81crvmdxj4a368k22rkj8nm374s44g1";
-      name = "breeze-plymouth-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/breeze-plymouth-5.22.90.tar.xz";
+      sha256 = "13ra7cy952pi2hi92n8zpgmxaa3i5qgrq75i2lynr9z47v3dzd1h";
+      name = "breeze-plymouth-5.22.90.tar.xz";
     };
   };
   discover = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/discover-5.22.5.tar.xz";
-      sha256 = "1c22910ainm4819xzkri8j2x8lng0g6zgmh1k770jsgjyg49x069";
-      name = "discover-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/discover-5.22.90.tar.xz";
+      sha256 = "1lml1gbmb7v7i8lrql1l35ai014fj3mrapghwjm453kicq2mn8dm";
+      name = "discover-5.22.90.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/drkonqi-5.22.5.tar.xz";
-      sha256 = "1f23p35wzsk0wx2kz0r7x616in6kizzdvl9j37v2a94hh8z3f7my";
-      name = "drkonqi-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/drkonqi-5.22.90.tar.xz";
+      sha256 = "0skak2vjb0cxip1wxcz0n8hipqsf1pkq3p3pgvgjyc1k6q8fwhdd";
+      name = "drkonqi-5.22.90.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kactivitymanagerd-5.22.5.tar.xz";
-      sha256 = "069a862myj9b0303qc6j8iv3mdja8qhzx5ax52206pjrglvn9ar2";
-      name = "kactivitymanagerd-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kactivitymanagerd-5.22.90.tar.xz";
+      sha256 = "0av4i4465vvah6x572sqkh07inwa42607brn5fmkfbv9917xqxc7";
+      name = "kactivitymanagerd-5.22.90.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kde-cli-tools-5.22.5.tar.xz";
-      sha256 = "1jj5vywai9di05wzr81dzvrcsb5h6l300llw3ma49f0jl4z3gjwh";
-      name = "kde-cli-tools-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kde-cli-tools-5.22.90.tar.xz";
+      sha256 = "12gb3f6z1sdd3gi0qw2kl8v72rz0c5daic8xnmr653a0mif5y9rf";
+      name = "kde-cli-tools-5.22.90.tar.xz";
     };
   };
-  kde-gtk-config = {
-    version = "5.22.5";
+  kdecoration = {
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kde-gtk-config-5.22.5.tar.xz";
-      sha256 = "0v0yjy6diwby3y71kkipx8h0wxfc49nwr2r3g2j8cf9ybqnwmy6s";
-      name = "kde-gtk-config-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kdecoration-5.22.90.tar.xz";
+      sha256 = "1hhxyvqjxyzinxfy2lymi1r5s3z4bj8xdxjr8yhbg9ws2jc4lcs3";
+      name = "kdecoration-5.22.90.tar.xz";
     };
   };
-  kdecoration = {
-    version = "5.22.5";
+  kde-gtk-config = {
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kdecoration-5.22.5.tar.xz";
-      sha256 = "1vqv44ls79x2d71ldkkkzpk4mzpv110y270wf1gbkmxaxwp20xxm";
-      name = "kdecoration-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kde-gtk-config-5.22.90.tar.xz";
+      sha256 = "0a58nsnzsxr73r4jq4mamjqsfbiv3fkc04v731bin716zac9ckkp";
+      name = "kde-gtk-config-5.22.90.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kdeplasma-addons-5.22.5.tar.xz";
-      sha256 = "00ricjqxcafhji8b33zqynrlh56z3nr516v5jghp8cz2wclvnh32";
-      name = "kdeplasma-addons-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kdeplasma-addons-5.22.90.tar.xz";
+      sha256 = "1k61p6r7jywk385yi76vayllq02qsnydhwpsnmbk0i4hzmz3j5iy";
+      name = "kdeplasma-addons-5.22.90.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kgamma5-5.22.5.tar.xz";
-      sha256 = "0m2h4wwkg3dnkvq31z8mvn4q1r7hwi1q2d7csy350ycrv9x7f402";
-      name = "kgamma5-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kgamma5-5.22.90.tar.xz";
+      sha256 = "0rl6hn6r8xss7h6jk2avcdywx1kik0qmvl1918spp3jb6mzw12mn";
+      name = "kgamma5-5.22.90.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/khotkeys-5.22.5.tar.xz";
-      sha256 = "1l0p9q7bmljism188mzssryyd31b1x0alivnpsk0jhhjr9hwbqb4";
-      name = "khotkeys-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/khotkeys-5.22.90.tar.xz";
+      sha256 = "15v4s97fgffhdjdrzfqqh5s6siz6pc7sbnpa0axg7f70cqx9hy6n";
+      name = "khotkeys-5.22.90.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kinfocenter-5.22.5.tar.xz";
-      sha256 = "1pxr4pihy6asflpij5r4payxnbagzkli3qm5zh4zgap4bhq447lm";
-      name = "kinfocenter-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kinfocenter-5.22.90.tar.xz";
+      sha256 = "09frf1f03mfrh21cw5vms3wy5ds9l0wqrsqz1hp70z7kgsnsqcc4";
+      name = "kinfocenter-5.22.90.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kmenuedit-5.22.5.tar.xz";
-      sha256 = "1in8q0hd8wgcnwmx0cpv2w5l2w75xhv5j38mc5py322h9gkg1mqs";
-      name = "kmenuedit-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kmenuedit-5.22.90.tar.xz";
+      sha256 = "12y7m1pvwjg8braw08iwrlsrjmw1sgxra2f3kxn2gfd4nl3yi8na";
+      name = "kmenuedit-5.22.90.tar.xz";
     };
   };
   kscreen = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kscreen-5.22.5.tar.xz";
-      sha256 = "0q0ykp10nwfzzxjrcra11k4b81di4r37jbhis4b9wn9j0pqv3ykb";
-      name = "kscreen-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kscreen-5.22.90.tar.xz";
+      sha256 = "0yg1rlcywmd294bx945q28sp6ba30ssm2bzxv0pkj814y74ynmhk";
+      name = "kscreen-5.22.90.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kscreenlocker-5.22.5.tar.xz";
-      sha256 = "107icbr0cdcpbzi5npgx3fw2m2wp1z91k1iw26n595dp3n2czv98";
-      name = "kscreenlocker-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kscreenlocker-5.22.90.tar.xz";
+      sha256 = "108q1j8jlx1vy4xiqqvwnphmj5gn1fidvw16r8s9aw3lvhxflrdf";
+      name = "kscreenlocker-5.22.90.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/ksshaskpass-5.22.5.tar.xz";
-      sha256 = "0ig2cx80ba57k9mq7bcnmriymjln7kvr81mgm5rsdi4asal2zpgp";
-      name = "ksshaskpass-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/ksshaskpass-5.22.90.tar.xz";
+      sha256 = "0hfnggb0xsfqjmxnl2diyynpjb9mw06cnvlcyz5lcr5yj45m9xa7";
+      name = "ksshaskpass-5.22.90.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/ksystemstats-5.22.5.tar.xz";
-      sha256 = "1cb5hbwnj6j9ziin6bflcz9b8jyvjqbqqhqbzvgs8dyji2xz0gb8";
-      name = "ksystemstats-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/ksystemstats-5.22.90.tar.xz";
+      sha256 = "0vi2y6ldy2kpj6d74iqxdixrdgf7bv2clf3hjkjl7g8ir5s7kvbv";
+      name = "ksystemstats-5.22.90.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kwallet-pam-5.22.5.tar.xz";
-      sha256 = "03rj2kgda1as547jjvvigkb4pblh1w9jv8hsrjrs5vwfir0ag8nq";
-      name = "kwallet-pam-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kwallet-pam-5.22.90.tar.xz";
+      sha256 = "0lhrra9jb372smk76yqxzvnh3s1z2kyxjikynsd833a517zmdrmn";
+      name = "kwallet-pam-5.22.90.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kwayland-integration-5.22.5.tar.xz";
-      sha256 = "0kgv6klb32y7ckflsi5xbs8ajn7zg461621fqhmgn1x54w931g2c";
-      name = "kwayland-integration-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kwayland-integration-5.22.90.tar.xz";
+      sha256 = "0dip95q2irzyksyidbpsx2yi879blzhwmbaw4kgf5brc7nans1cj";
+      name = "kwayland-integration-5.22.90.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kwayland-server-5.22.5.tar.xz";
-      sha256 = "17gkbcam9dpqbw618rvb5ia8inp0yvpyr3bxd0fn4fdj57bbsr6x";
-      name = "kwayland-server-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kwayland-server-5.22.90.tar.xz";
+      sha256 = "0yvri03m1psg35vlwfz0h7hlplsgkhdfs413kkaiy8c5dmbqn695";
+      name = "kwayland-server-5.22.90.tar.xz";
     };
   };
   kwin = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kwin-5.22.5.tar.xz";
-      sha256 = "18zmzhmjr6q5vsfd7lr0ym5ga7l2x8xcxqizmpfnb7hv3kaax38j";
-      name = "kwin-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kwin-5.22.90.tar.xz";
+      sha256 = "1d123kbm8ym1b81875plavxnrvxgyn0r9r1frr32s76pgn0kmdag";
+      name = "kwin-5.22.90.tar.xz";
     };
   };
   kwrited = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/kwrited-5.22.5.tar.xz";
-      sha256 = "02cffj88hqs5rfvrkkmk9z23qsdnqhavm98hksx1v5ajjh4rbgb3";
-      name = "kwrited-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/kwrited-5.22.90.tar.xz";
+      sha256 = "1whp9lc9gx06694m8c6w2imrvh3130h86dgq5h903sj2idanpvzx";
+      name = "kwrited-5.22.90.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/layer-shell-qt-5.22.5.tar.xz";
-      sha256 = "0i9gsckqk9608drxvym6ghcwxqilcf6ilcxq48sbrnpswid71k7z";
-      name = "layer-shell-qt-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/layer-shell-qt-5.22.90.tar.xz";
+      sha256 = "0l5r8a7wcc1rpzdq0jp0vnvpmp7y0cs9c3y3cjvp43692iyp0n65";
+      name = "layer-shell-qt-5.22.90.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/libkscreen-5.22.5.tar.xz";
-      sha256 = "1qqnra28r698kbps6ywk22ncac4sm3f9d9wrwmicp963mkmwlksv";
-      name = "libkscreen-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/libkscreen-5.22.90.tar.xz";
+      sha256 = "1b3g6mz7ss59vvrkm5bq5xm2fw3qfg60jy6hjff9kiwa5sj9kq75";
+      name = "libkscreen-5.22.90.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/libksysguard-5.22.5.tar.xz";
-      sha256 = "1hkjsjfl4hsxbk998hpq4f38rahqfx6nmznbh0dqrymadfbsn8m5";
-      name = "libksysguard-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/libksysguard-5.22.90.tar.xz";
+      sha256 = "125zjv15k9kydj199zi59rhi0y12qjiljb0b491zf30sbzwxdsp8";
+      name = "libksysguard-5.22.90.tar.xz";
     };
   };
   milou = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/milou-5.22.5.tar.xz";
-      sha256 = "1d1zg1fbhl6cbxfhgrp9njvpcn052psn96cfyw314255v532phpp";
-      name = "milou-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/milou-5.22.90.tar.xz";
+      sha256 = "0y9zywrkwps183kysa4rp4g7pzqgihhajsdh1afj3qvzl6ln8rin";
+      name = "milou-5.22.90.tar.xz";
     };
   };
   oxygen = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/oxygen-5.22.5.tar.xz";
-      sha256 = "0fy4dr8kjyh96w482qbf47vkbnb2qqwwp8d0jlf0xc20w6fb4fqc";
-      name = "oxygen-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/oxygen-5.22.90.tar.xz";
+      sha256 = "19fgv16a39ymnv2bw77ra6gdv1859xssa1ssxawyrvfr5l1rn5dk";
+      name = "oxygen-5.22.90.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-browser-integration-5.22.5.tar.xz";
-      sha256 = "1zkz4qd9nk2kw8zx0mj0p5q4yclmfgz5ihfmgqb2iw4j0d2ckw8f";
-      name = "plasma-browser-integration-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-browser-integration-5.22.90.tar.xz";
+      sha256 = "07b1lkb29f2f9xn9n0ajc7zx1yzjbsazgmy8y2db8gnv6lc92nkl";
+      name = "plasma-browser-integration-5.22.90.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-desktop-5.22.5.tar.xz";
-      sha256 = "1kmcmpfjgmiazalczjchyrvgy365s1gqdnyv3xav4g4irb62llxl";
-      name = "plasma-desktop-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-desktop-5.22.90.tar.xz";
+      sha256 = "17z6z2y261pbjq13p3d4wy5cmflhlsx6lyw02fynzvy7x460j20x";
+      name = "plasma-desktop-5.22.90.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-disks-5.22.5.tar.xz";
-      sha256 = "14ml1vxdp6brms8yqg5x96bad2r9n81cki91fsq6qk0aq098dqbh";
-      name = "plasma-disks-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-disks-5.22.90.tar.xz";
+      sha256 = "0zwshbqbibar7bvi29sc2n7ssxx787sa3llg782dp667j51zbnf4";
+      name = "plasma-disks-5.22.90.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-firewall-5.22.5.tar.xz";
-      sha256 = "19ii5ha3m9jmfrdg59z9nfx8frmp4f2gc3a7c0krsnajhyrm0npg";
-      name = "plasma-firewall-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-firewall-5.22.90.tar.xz";
+      sha256 = "19h1z4j86bfmvzbnhnc1hvdnspams5yazyq577cl1lwfaybw7f35";
+      name = "plasma-firewall-5.22.90.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-integration-5.22.5.tar.xz";
-      sha256 = "0w7jnsyz876k6kzppd6lx0i58ywbfhaycsnq3nn2s10im7ql7ir8";
-      name = "plasma-integration-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-integration-5.22.90.tar.xz";
+      sha256 = "1r7ca133mqhmaf9nx1amr6iz17yki7cd2j4anfd4h35mjhpdfccq";
+      name = "plasma-integration-5.22.90.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-nano-5.22.5.tar.xz";
-      sha256 = "0i8r8mxf00c0rfnybxy2nzl2hn2r7vqfzwlbmkykd6b1z333xfjh";
-      name = "plasma-nano-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-nano-5.22.90.tar.xz";
+      sha256 = "0laz4hy6szji68iq35kc8irbm9vklh56mgvm1ydh2x8rxx63r2sz";
+      name = "plasma-nano-5.22.90.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-nm-5.22.5.tar.xz";
-      sha256 = "0jgwp41l4h16qyif2bwnsdfd190ykpddv7gi3zrcmc57fnhrzavz";
-      name = "plasma-nm-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-nm-5.22.90.tar.xz";
+      sha256 = "16sfdm8fyhz2vrn6sypksaa7lq5m975f329kc0ph750mgf41z708";
+      name = "plasma-nm-5.22.90.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-pa-5.22.5.tar.xz";
-      sha256 = "1axm564si8g9j9f9ndvq39x7s6awiwiiyqnvs1wf76miyyjfdba0";
-      name = "plasma-pa-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-pa-5.22.90.tar.xz";
+      sha256 = "0nwk6n1rppx8yawgk02hg1x550807nccxf3gsjpaih4zjq8rs77j";
+      name = "plasma-pa-5.22.90.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-phone-components-5.22.5.tar.xz";
-      sha256 = "1m2swgkydjrpxsnj87fs8zkyavba6zrfrzvimbhxf15c3199yrj0";
-      name = "plasma-phone-components-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-phone-components-5.22.90.tar.xz";
+      sha256 = "19y0gn01vk2cs2jy74828q73qcar0ba4hky63k19yzmgxc8dqn1s";
+      name = "plasma-phone-components-5.22.90.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-sdk-5.22.5.tar.xz";
-      sha256 = "0gvmvdlqjm2kvkb7bw3bhryql4d9mp0max89l9y25kzqadd6byad";
-      name = "plasma-sdk-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-sdk-5.22.90.tar.xz";
+      sha256 = "0xbrc0qpsblzs9rwkxclygq5k9mdkrh7mk7k1l0599fd4hp1jdv5";
+      name = "plasma-sdk-5.22.90.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-systemmonitor-5.22.5.tar.xz";
-      sha256 = "18s72vdcx4jrjs1hfr7mq8zjng2pmba2x23k11jdk8hxl7msm7nx";
-      name = "plasma-systemmonitor-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-systemmonitor-5.22.90.tar.xz";
+      sha256 = "18kqbi76jhlm9v2h0kqgsy8c418vwx97fyagwa2dlyx0x5q2n0f5";
+      name = "plasma-systemmonitor-5.22.90.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-tests-5.22.5.tar.xz";
-      sha256 = "1wmwm9mmdy98qrmr0r8h99j0cpmib2vyv66jk99wf43bwddy2hxi";
-      name = "plasma-tests-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-tests-5.22.90.tar.xz";
+      sha256 = "0pf24331dnq6kqh3gyrxcihjjxg1zn017hrgxpkyfd9ykykc5507";
+      name = "plasma-tests-5.22.90.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-thunderbolt-5.22.5.tar.xz";
-      sha256 = "13rjn21sdga5yx9983zx26jdb260lg5815ilfjnkdfp7g6ckjlmc";
-      name = "plasma-thunderbolt-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-thunderbolt-5.22.90.tar.xz";
+      sha256 = "10qhp9c2idbichqn6mikmsrw09vb0rkwsd30ypjajqg6bjf7dy44";
+      name = "plasma-thunderbolt-5.22.90.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-vault-5.22.5.tar.xz";
-      sha256 = "1ap9kp9agnqljlszzkd14sivpfz9ihjlhq67lhg2sg570s8ng4a0";
-      name = "plasma-vault-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-vault-5.22.90.tar.xz";
+      sha256 = "1ikca6b78xb7a8xph5fc9f6i3n513gakhir4vsp23609a6aliv22";
+      name = "plasma-vault-5.22.90.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-workspace-5.22.5.tar.xz";
-      sha256 = "01inn7jawqn5brcmbglqs3szfzkq637qzf39kya8siq3lgg14bpj";
-      name = "plasma-workspace-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-workspace-5.22.90.tar.xz";
+      sha256 = "1cxzv9l0vn8yzgxb0vk2awp70vpdmpc0dp974jvvhfvjf8p2hs7r";
+      name = "plasma-workspace-5.22.90.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plasma-workspace-wallpapers-5.22.5.tar.xz";
-      sha256 = "1h582vqw14zyngfyjppg6lgs17d1nmc7gcr8kw1zzbc0ynbl68dy";
-      name = "plasma-workspace-wallpapers-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plasma-workspace-wallpapers-5.22.90.tar.xz";
+      sha256 = "1nlqabgd5w8q6ppflzrasy3xr12bnwngnbcyip44n7vm2r9ma853";
+      name = "plasma-workspace-wallpapers-5.22.90.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/plymouth-kcm-5.22.5.tar.xz";
-      sha256 = "1rn8c0z6ycagmxm72gs9cm6pwv1fy8zg5881brglpxy8x63prb9g";
-      name = "plymouth-kcm-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/plymouth-kcm-5.22.90.tar.xz";
+      sha256 = "0pkvqlhgk822ykgpf02dl4w6l8g2g7jdbsa2m64s5wfr06rsd8cs";
+      name = "plymouth-kcm-5.22.90.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.22.5";
+    version = "1-5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/polkit-kde-agent-1-5.22.5.tar.xz";
-      sha256 = "1a1b4baszlx01x4n66wikgw8z7wwnycz5rqzjr8r6q1b9dafmqv0";
-      name = "polkit-kde-agent-1-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/polkit-kde-agent-1-5.22.90.tar.xz";
+      sha256 = "0z5aarvj8057b3d5wfkr90as9lpx785223m9ahci577iax06nkp2";
+      name = "polkit-kde-agent-1-5.22.90.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/powerdevil-5.22.5.tar.xz";
-      sha256 = "17qw7w9h60illpzd1zlymdipx0mpwfhn12d9k0f165qcabk02wsr";
-      name = "powerdevil-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/powerdevil-5.22.90.tar.xz";
+      sha256 = "0fmj8ak4c044hq7m2jv5j6vbzs4y4h7iz52xx1c5yh76fxpc2v4x";
+      name = "powerdevil-5.22.90.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/qqc2-breeze-style-5.22.5.tar.xz";
-      sha256 = "0qi8b11f45lnyy09w3b65h0s7qj7d40b7ppwy8mapr92m0zqrkpf";
-      name = "qqc2-breeze-style-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/qqc2-breeze-style-5.22.90.tar.xz";
+      sha256 = "1km05fdravjhq9nh2yv1sh53kvd9a1ncny946msplv1lpih1d5fa";
+      name = "qqc2-breeze-style-5.22.90.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/sddm-kcm-5.22.5.tar.xz";
-      sha256 = "163p426bd9zfval5zz2hmq3na0px3pz016shzzgna3rqwh7s8sa6";
-      name = "sddm-kcm-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/sddm-kcm-5.22.90.tar.xz";
+      sha256 = "1sdi76h28wik9yjj7m7v87imd4k00pp92sd22hv4yn5hzxqbmh87";
+      name = "sddm-kcm-5.22.90.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/systemsettings-5.22.5.tar.xz";
-      sha256 = "1fvmp6nhmn71hxrf0nfg9m8ifp36kvk5k550hiazgz63l7x7hyfc";
-      name = "systemsettings-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/systemsettings-5.22.90.tar.xz";
+      sha256 = "05y969x8rf2bm87dsi70wniiq77zbsyxkzs3jc11yxn2qivinpnk";
+      name = "systemsettings-5.22.90.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.22.5";
+    version = "5.22.90";
     src = fetchurl {
-      url = "${mirror}/stable/plasma/5.22.5/xdg-desktop-portal-kde-5.22.5.tar.xz";
-      sha256 = "00d6dh9jh15y0ndcrm86wzhmpv81s9pm0x0pbiywdia606yp27c6";
-      name = "xdg-desktop-portal-kde-5.22.5.tar.xz";
+      url = "${mirror}/unstable/plasma/5.22.90/xdg-desktop-portal-kde-5.22.90.tar.xz";
+      sha256 = "1xxalwa6pvy6nv8amlj551yl37bm40sfm1mxnirnqdpbx0aybfn1";
+      name = "xdg-desktop-portal-kde-5.22.90.tar.xz";
     };
   };
 }
