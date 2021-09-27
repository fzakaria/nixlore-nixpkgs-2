From: "Yaroslav Bolyukin" <iam@lach.pw>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/18] plasma5: 5.22.90 -> 5.23.0
Date: Mon, 27 Sep 2021 20:01:59 +0000
Message-ID: <139657.patch.d40a9e79e424@nixpkgs.nixlore.dev>
In-Reply-To: <139657@nixpkgs.nixlore.dev>
References: <139657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139657/commits/d40a9e79e4241007cb4dbed72e8cbbf23561dada
X-GitHub-Login: CertainLach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Yaroslav Bolyukin <iam@lach.pw>
---
 pkgs/desktops/plasma-5/fetch.sh |   2 +-
 pkgs/desktops/plasma-5/srcs.nix | 424 ++++++++++++++++----------------
 2 files changed, 213 insertions(+), 213 deletions(-)

diff --git a/pkgs/desktops/plasma-5/fetch.sh b/pkgs/desktops/plasma-5/fetch.sh
index 5af325b33f27..d2e183acc55b 100644
--- a/pkgs/desktops/plasma-5/fetch.sh
+++ b/pkgs/desktops/plasma-5/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/unstable/plasma/5.22.90/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/plasma/5.23.0/ -A '*.tar.xz' )
diff --git a/pkgs/desktops/plasma-5/srcs.nix b/pkgs/desktops/plasma-5/srcs.nix
index 3fe059067abd..9adb50e9b7ab 100644
--- a/pkgs/desktops/plasma-5/srcs.nix
+++ b/pkgs/desktops/plasma-5/srcs.nix
@@ -4,427 +4,427 @@
 
 {
   bluedevil = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/bluedevil-5.22.90.tar.xz";
-      sha256 = "0qmsi70d1xg2brwqsk8g95bf84l98v8ya1866za3bbfww261gjfm";
-      name = "bluedevil-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/bluedevil-5.23.0.tar.xz";
+      sha256 = "0s08wm3mqqssd134pl90gbhx3h2v0hr2isc96k4hgkx3yw6hy7n2";
+      name = "bluedevil-5.23.0.tar.xz";
     };
   };
   breeze = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/breeze-5.22.90.tar.xz";
-      sha256 = "12cl33j6nmqvdnyi9lffbqi0wbk9i9mv9awmk0mfi2c8rci7kk0n";
-      name = "breeze-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/breeze-5.23.0.tar.xz";
+      sha256 = "17pxddq3vanrvm69qpk2q86pznkm3xiq55bd92bmh3ynndlg20r0";
+      name = "breeze-5.23.0.tar.xz";
     };
   };
   breeze-grub = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/breeze-grub-5.22.90.tar.xz";
-      sha256 = "1yvmyp20mgbcrbbbaaphprphg7nmx0r10jsbcxjwcslwxlkll4cz";
-      name = "breeze-grub-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/breeze-grub-5.23.0.tar.xz";
+      sha256 = "0cmx7hd3ya2s2ardn3b2hvx6x5p7pzrr50ixbpb6fga55spmd6xw";
+      name = "breeze-grub-5.23.0.tar.xz";
     };
   };
   breeze-gtk = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/breeze-gtk-5.22.90.tar.xz";
-      sha256 = "19p78gq8s51k277330dxdqcf78rjlh2ai8bh22h027rjkqdncbg0";
-      name = "breeze-gtk-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/breeze-gtk-5.23.0.tar.xz";
+      sha256 = "1md0y8yndjrs5xs2xqj6ir2f7mvjwdk4f3lprvgzhi115sx4kswj";
+      name = "breeze-gtk-5.23.0.tar.xz";
     };
   };
   breeze-plymouth = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/breeze-plymouth-5.22.90.tar.xz";
-      sha256 = "13ra7cy952pi2hi92n8zpgmxaa3i5qgrq75i2lynr9z47v3dzd1h";
-      name = "breeze-plymouth-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/breeze-plymouth-5.23.0.tar.xz";
+      sha256 = "0icwda2vc1j57nnwpizgmnvz43nalfwwyzf2in31p3lbv5snmx9p";
+      name = "breeze-plymouth-5.23.0.tar.xz";
     };
   };
   discover = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/discover-5.22.90.tar.xz";
-      sha256 = "1lml1gbmb7v7i8lrql1l35ai014fj3mrapghwjm453kicq2mn8dm";
-      name = "discover-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/discover-5.23.0.tar.xz";
+      sha256 = "0la65rgjsdmgn5isi62s5rnf04dnxqpwgzibb081h66897yjfsjk";
+      name = "discover-5.23.0.tar.xz";
     };
   };
   drkonqi = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/drkonqi-5.22.90.tar.xz";
-      sha256 = "0skak2vjb0cxip1wxcz0n8hipqsf1pkq3p3pgvgjyc1k6q8fwhdd";
-      name = "drkonqi-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/drkonqi-5.23.0.tar.xz";
+      sha256 = "1nsycmm12rf5d3nsisbcwzq3spfnk4hdg1b8a3fvilw3gqsz96si";
+      name = "drkonqi-5.23.0.tar.xz";
     };
   };
   kactivitymanagerd = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kactivitymanagerd-5.22.90.tar.xz";
-      sha256 = "0av4i4465vvah6x572sqkh07inwa42607brn5fmkfbv9917xqxc7";
-      name = "kactivitymanagerd-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kactivitymanagerd-5.23.0.tar.xz";
+      sha256 = "18ja2nbzjpyp6hq5hcvvgc88dy0xyj8m8qgvhb3l8bl9xpnxjb4i";
+      name = "kactivitymanagerd-5.23.0.tar.xz";
     };
   };
   kde-cli-tools = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kde-cli-tools-5.22.90.tar.xz";
-      sha256 = "12gb3f6z1sdd3gi0qw2kl8v72rz0c5daic8xnmr653a0mif5y9rf";
-      name = "kde-cli-tools-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kde-cli-tools-5.23.0.tar.xz";
+      sha256 = "0s45vxkx7c881f1a98gpag8dqvy18l1lyfyws54arhb98zjdcwmf";
+      name = "kde-cli-tools-5.23.0.tar.xz";
     };
   };
   kdecoration = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kdecoration-5.22.90.tar.xz";
-      sha256 = "1hhxyvqjxyzinxfy2lymi1r5s3z4bj8xdxjr8yhbg9ws2jc4lcs3";
-      name = "kdecoration-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kdecoration-5.23.0.tar.xz";
+      sha256 = "1achvv45m4lx0ngrpdmk17x0xpgldmldd7c3ki8dy38m2jzk3d5i";
+      name = "kdecoration-5.23.0.tar.xz";
     };
   };
   kde-gtk-config = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kde-gtk-config-5.22.90.tar.xz";
-      sha256 = "0a58nsnzsxr73r4jq4mamjqsfbiv3fkc04v731bin716zac9ckkp";
-      name = "kde-gtk-config-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kde-gtk-config-5.23.0.tar.xz";
+      sha256 = "1cqixvwxjy8clyb2q20qf662s9gkidgkjqb73n0p6xc7lf1fm126";
+      name = "kde-gtk-config-5.23.0.tar.xz";
     };
   };
   kdeplasma-addons = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kdeplasma-addons-5.22.90.tar.xz";
-      sha256 = "1k61p6r7jywk385yi76vayllq02qsnydhwpsnmbk0i4hzmz3j5iy";
-      name = "kdeplasma-addons-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kdeplasma-addons-5.23.0.tar.xz";
+      sha256 = "1f4i1y0n0pc6g7r8wldmryph4nv4p3qazry0fxrzi20gr7igj59g";
+      name = "kdeplasma-addons-5.23.0.tar.xz";
     };
   };
   kgamma5 = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kgamma5-5.22.90.tar.xz";
-      sha256 = "0rl6hn6r8xss7h6jk2avcdywx1kik0qmvl1918spp3jb6mzw12mn";
-      name = "kgamma5-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kgamma5-5.23.0.tar.xz";
+      sha256 = "1x4hc47dqhyn6hsznrr4kdpim5vg945ilyfnwxnz8508q0vz47x3";
+      name = "kgamma5-5.23.0.tar.xz";
     };
   };
   khotkeys = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/khotkeys-5.22.90.tar.xz";
-      sha256 = "15v4s97fgffhdjdrzfqqh5s6siz6pc7sbnpa0axg7f70cqx9hy6n";
-      name = "khotkeys-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/khotkeys-5.23.0.tar.xz";
+      sha256 = "0xhgrdi2cljmcagi0h3725zavxi5rraxl4kr5as3v1bn562gc4qg";
+      name = "khotkeys-5.23.0.tar.xz";
     };
   };
   kinfocenter = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kinfocenter-5.22.90.tar.xz";
-      sha256 = "09frf1f03mfrh21cw5vms3wy5ds9l0wqrsqz1hp70z7kgsnsqcc4";
-      name = "kinfocenter-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kinfocenter-5.23.0.tar.xz";
+      sha256 = "0zg0g3jv9xplsq54jg90110bqvqlyh70s32c3dy5qc0xk9p7xbsb";
+      name = "kinfocenter-5.23.0.tar.xz";
     };
   };
   kmenuedit = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kmenuedit-5.22.90.tar.xz";
-      sha256 = "12y7m1pvwjg8braw08iwrlsrjmw1sgxra2f3kxn2gfd4nl3yi8na";
-      name = "kmenuedit-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kmenuedit-5.23.0.tar.xz";
+      sha256 = "0vhf6zxzqkzrvm2966wgw9z04v6y8avvlrfckpvsks5r9v956l5j";
+      name = "kmenuedit-5.23.0.tar.xz";
     };
   };
   kscreen = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kscreen-5.22.90.tar.xz";
-      sha256 = "0yg1rlcywmd294bx945q28sp6ba30ssm2bzxv0pkj814y74ynmhk";
-      name = "kscreen-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kscreen-5.23.0.tar.xz";
+      sha256 = "0fzq1kzgq3q2vyvbisan3ahdx28vsbrhn2zb5d33hy3xncnrmji5";
+      name = "kscreen-5.23.0.tar.xz";
     };
   };
   kscreenlocker = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kscreenlocker-5.22.90.tar.xz";
-      sha256 = "108q1j8jlx1vy4xiqqvwnphmj5gn1fidvw16r8s9aw3lvhxflrdf";
-      name = "kscreenlocker-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kscreenlocker-5.23.0.tar.xz";
+      sha256 = "0k1j07r4vk1a5jpf81l8x48x4frclzxz2infv974av4ikv4d6bw3";
+      name = "kscreenlocker-5.23.0.tar.xz";
     };
   };
   ksshaskpass = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/ksshaskpass-5.22.90.tar.xz";
-      sha256 = "0hfnggb0xsfqjmxnl2diyynpjb9mw06cnvlcyz5lcr5yj45m9xa7";
-      name = "ksshaskpass-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/ksshaskpass-5.23.0.tar.xz";
+      sha256 = "0qy1137cm997s1c5ai8jywrnr3z30pn9msvic6i5vib2kc3j0v58";
+      name = "ksshaskpass-5.23.0.tar.xz";
     };
   };
   ksystemstats = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/ksystemstats-5.22.90.tar.xz";
-      sha256 = "0vi2y6ldy2kpj6d74iqxdixrdgf7bv2clf3hjkjl7g8ir5s7kvbv";
-      name = "ksystemstats-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/ksystemstats-5.23.0.tar.xz";
+      sha256 = "1sxdpj680q0qygvsx6parl9dlhcir4269mvx5rc63g9b8zf9v3d5";
+      name = "ksystemstats-5.23.0.tar.xz";
     };
   };
   kwallet-pam = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kwallet-pam-5.22.90.tar.xz";
-      sha256 = "0lhrra9jb372smk76yqxzvnh3s1z2kyxjikynsd833a517zmdrmn";
-      name = "kwallet-pam-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kwallet-pam-5.23.0.tar.xz";
+      sha256 = "0wvi85yw7cvkszq0nj9hvgk7a8jbbwvdd1bi3ipjh1wchzrmivnp";
+      name = "kwallet-pam-5.23.0.tar.xz";
     };
   };
   kwayland-integration = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kwayland-integration-5.22.90.tar.xz";
-      sha256 = "0dip95q2irzyksyidbpsx2yi879blzhwmbaw4kgf5brc7nans1cj";
-      name = "kwayland-integration-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kwayland-integration-5.23.0.tar.xz";
+      sha256 = "1kaabsd3s7ic52ppd97mpilz6kf3bdqis1fznrpr1wljpjpqvrh7";
+      name = "kwayland-integration-5.23.0.tar.xz";
     };
   };
   kwayland-server = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kwayland-server-5.22.90.tar.xz";
-      sha256 = "0yvri03m1psg35vlwfz0h7hlplsgkhdfs413kkaiy8c5dmbqn695";
-      name = "kwayland-server-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kwayland-server-5.23.0.tar.xz";
+      sha256 = "0wfnf5j2lbh381pxnnr2xzjj8d6fxrwd8y4rm2pq4igpk8jdf29h";
+      name = "kwayland-server-5.23.0.tar.xz";
     };
   };
   kwin = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kwin-5.22.90.tar.xz";
-      sha256 = "1d123kbm8ym1b81875plavxnrvxgyn0r9r1frr32s76pgn0kmdag";
-      name = "kwin-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kwin-5.23.0.tar.xz";
+      sha256 = "07sm3a7jgpy9kniigrzr3anzrmxbqqb7kdz1i0nck8zs903gfx5s";
+      name = "kwin-5.23.0.tar.xz";
     };
   };
   kwrited = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/kwrited-5.22.90.tar.xz";
-      sha256 = "1whp9lc9gx06694m8c6w2imrvh3130h86dgq5h903sj2idanpvzx";
-      name = "kwrited-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/kwrited-5.23.0.tar.xz";
+      sha256 = "1ywzk5a1iywlv7r0nzkgxv6vrp5awg3cxa18nlll2pxpdxflp9v5";
+      name = "kwrited-5.23.0.tar.xz";
     };
   };
   layer-shell-qt = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/layer-shell-qt-5.22.90.tar.xz";
-      sha256 = "0l5r8a7wcc1rpzdq0jp0vnvpmp7y0cs9c3y3cjvp43692iyp0n65";
-      name = "layer-shell-qt-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/layer-shell-qt-5.23.0.tar.xz";
+      sha256 = "0pkbx5n043y8qk2lg1k2sils9y00gzihj8rv4c2j1qa4ksnpf4zp";
+      name = "layer-shell-qt-5.23.0.tar.xz";
     };
   };
   libkscreen = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/libkscreen-5.22.90.tar.xz";
-      sha256 = "1b3g6mz7ss59vvrkm5bq5xm2fw3qfg60jy6hjff9kiwa5sj9kq75";
-      name = "libkscreen-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/libkscreen-5.23.0.tar.xz";
+      sha256 = "1rgi9snp808nsla5g9dq4jrfi9l0pligxf5ylg2wrb430sw8fjy6";
+      name = "libkscreen-5.23.0.tar.xz";
     };
   };
   libksysguard = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/libksysguard-5.22.90.tar.xz";
-      sha256 = "125zjv15k9kydj199zi59rhi0y12qjiljb0b491zf30sbzwxdsp8";
-      name = "libksysguard-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/libksysguard-5.23.0.tar.xz";
+      sha256 = "1sv1vpyg4x8zjf1z9hgals58df3sd4yiacvniq2yr1b0h0zdqyf3";
+      name = "libksysguard-5.23.0.tar.xz";
     };
   };
   milou = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/milou-5.22.90.tar.xz";
-      sha256 = "0y9zywrkwps183kysa4rp4g7pzqgihhajsdh1afj3qvzl6ln8rin";
-      name = "milou-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/milou-5.23.0.tar.xz";
+      sha256 = "1fcyprmw3xk115jzy80wpfvacqiqx537cfsl17y0cwn4p6rh6pqi";
+      name = "milou-5.23.0.tar.xz";
     };
   };
   oxygen = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/oxygen-5.22.90.tar.xz";
-      sha256 = "19fgv16a39ymnv2bw77ra6gdv1859xssa1ssxawyrvfr5l1rn5dk";
-      name = "oxygen-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/oxygen-5.23.0.tar.xz";
+      sha256 = "17p0pzn4ia7nan02aci08754klfzb78mr1rl43c0skfabqpfs13c";
+      name = "oxygen-5.23.0.tar.xz";
     };
   };
   plasma-browser-integration = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-browser-integration-5.22.90.tar.xz";
-      sha256 = "07b1lkb29f2f9xn9n0ajc7zx1yzjbsazgmy8y2db8gnv6lc92nkl";
-      name = "plasma-browser-integration-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-browser-integration-5.23.0.tar.xz";
+      sha256 = "0ppafzm0a2cr7dih9cvb98x1mzr98d5h0hzr3yi4qvyycrg0rgsw";
+      name = "plasma-browser-integration-5.23.0.tar.xz";
     };
   };
   plasma-desktop = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-desktop-5.22.90.tar.xz";
-      sha256 = "17z6z2y261pbjq13p3d4wy5cmflhlsx6lyw02fynzvy7x460j20x";
-      name = "plasma-desktop-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-desktop-5.23.0.tar.xz";
+      sha256 = "0xwwmqn56yqmk8zfgrq8mkbkzp31hpskp56vlby2cfwzhdn80sil";
+      name = "plasma-desktop-5.23.0.tar.xz";
     };
   };
   plasma-disks = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-disks-5.22.90.tar.xz";
-      sha256 = "0zwshbqbibar7bvi29sc2n7ssxx787sa3llg782dp667j51zbnf4";
-      name = "plasma-disks-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-disks-5.23.0.tar.xz";
+      sha256 = "0vwcir75rv9c1p0m6zay2xni32n6qmgdz132pzrd248pahifg2px";
+      name = "plasma-disks-5.23.0.tar.xz";
     };
   };
   plasma-firewall = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-firewall-5.22.90.tar.xz";
-      sha256 = "19h1z4j86bfmvzbnhnc1hvdnspams5yazyq577cl1lwfaybw7f35";
-      name = "plasma-firewall-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-firewall-5.23.0.tar.xz";
+      sha256 = "00az2b8r1ab4cqvqjnwdk6n6lcxapf2yzwfsm18h8kpvaxck5szq";
+      name = "plasma-firewall-5.23.0.tar.xz";
     };
   };
   plasma-integration = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-integration-5.22.90.tar.xz";
-      sha256 = "1r7ca133mqhmaf9nx1amr6iz17yki7cd2j4anfd4h35mjhpdfccq";
-      name = "plasma-integration-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-integration-5.23.0.tar.xz";
+      sha256 = "0rbr7b9jr01kmi37fpy5b7awy2a6sx438wpdhrm2yxyqaaaqac09";
+      name = "plasma-integration-5.23.0.tar.xz";
     };
   };
   plasma-nano = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-nano-5.22.90.tar.xz";
-      sha256 = "0laz4hy6szji68iq35kc8irbm9vklh56mgvm1ydh2x8rxx63r2sz";
-      name = "plasma-nano-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-nano-5.23.0.tar.xz";
+      sha256 = "156a6phw5dfqmkks77wx7v2m0flngzn30bsbzzlhfsy6ja20xnpw";
+      name = "plasma-nano-5.23.0.tar.xz";
     };
   };
   plasma-nm = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-nm-5.22.90.tar.xz";
-      sha256 = "16sfdm8fyhz2vrn6sypksaa7lq5m975f329kc0ph750mgf41z708";
-      name = "plasma-nm-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-nm-5.23.0.tar.xz";
+      sha256 = "0f7fhg0axwj5jhg8l14gv4y227a8wzpd60a1qqqv87bd1pqxqgxb";
+      name = "plasma-nm-5.23.0.tar.xz";
     };
   };
   plasma-pa = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-pa-5.22.90.tar.xz";
-      sha256 = "0nwk6n1rppx8yawgk02hg1x550807nccxf3gsjpaih4zjq8rs77j";
-      name = "plasma-pa-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-pa-5.23.0.tar.xz";
+      sha256 = "1d0w6fbrardr8b39n9zd11dm5qb0jqsznqwjq67987g4bqykai00";
+      name = "plasma-pa-5.23.0.tar.xz";
     };
   };
   plasma-phone-components = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-phone-components-5.22.90.tar.xz";
-      sha256 = "19y0gn01vk2cs2jy74828q73qcar0ba4hky63k19yzmgxc8dqn1s";
-      name = "plasma-phone-components-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-phone-components-5.23.0.tar.xz";
+      sha256 = "1w246jpivd9x7f2hbbci933w44580wb8hciyskpisj939j7q32ws";
+      name = "plasma-phone-components-5.23.0.tar.xz";
     };
   };
   plasma-sdk = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-sdk-5.22.90.tar.xz";
-      sha256 = "0xbrc0qpsblzs9rwkxclygq5k9mdkrh7mk7k1l0599fd4hp1jdv5";
-      name = "plasma-sdk-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-sdk-5.23.0.tar.xz";
+      sha256 = "0bq9y0lln93qsvd2jcw614n5mwpvl2cqly4i52kzwg0ga5i7imby";
+      name = "plasma-sdk-5.23.0.tar.xz";
     };
   };
   plasma-systemmonitor = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-systemmonitor-5.22.90.tar.xz";
-      sha256 = "18kqbi76jhlm9v2h0kqgsy8c418vwx97fyagwa2dlyx0x5q2n0f5";
-      name = "plasma-systemmonitor-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-systemmonitor-5.23.0.tar.xz";
+      sha256 = "1llhl1q6jqk676v66lbfdjppyf12lhkxmqkb0zdl8mg71qh5yk2w";
+      name = "plasma-systemmonitor-5.23.0.tar.xz";
     };
   };
   plasma-tests = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-tests-5.22.90.tar.xz";
-      sha256 = "0pf24331dnq6kqh3gyrxcihjjxg1zn017hrgxpkyfd9ykykc5507";
-      name = "plasma-tests-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-tests-5.23.0.tar.xz";
+      sha256 = "0f12wqklrr949pdkskj0cd0ry4xykaq7bvhnz6gmc8lp4vzxivnd";
+      name = "plasma-tests-5.23.0.tar.xz";
     };
   };
   plasma-thunderbolt = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-thunderbolt-5.22.90.tar.xz";
-      sha256 = "10qhp9c2idbichqn6mikmsrw09vb0rkwsd30ypjajqg6bjf7dy44";
-      name = "plasma-thunderbolt-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-thunderbolt-5.23.0.tar.xz";
+      sha256 = "0b1gv000m0nnn05q8ssypv54n3a9wxy57jkxhxlmb1x3m1m59297";
+      name = "plasma-thunderbolt-5.23.0.tar.xz";
     };
   };
   plasma-vault = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-vault-5.22.90.tar.xz";
-      sha256 = "1ikca6b78xb7a8xph5fc9f6i3n513gakhir4vsp23609a6aliv22";
-      name = "plasma-vault-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-vault-5.23.0.tar.xz";
+      sha256 = "0vyzhxi0jq8i6hlr1kinwdvc5m6x9c7w15flin83yifrh6ilvgi1";
+      name = "plasma-vault-5.23.0.tar.xz";
     };
   };
   plasma-workspace = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-workspace-5.22.90.tar.xz";
-      sha256 = "1cxzv9l0vn8yzgxb0vk2awp70vpdmpc0dp974jvvhfvjf8p2hs7r";
-      name = "plasma-workspace-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-workspace-5.23.0.tar.xz";
+      sha256 = "0rcrlgg7kd1sqy66a0jadsik4pcj1b55wvciz9gynwlscccwpas9";
+      name = "plasma-workspace-5.23.0.tar.xz";
     };
   };
   plasma-workspace-wallpapers = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plasma-workspace-wallpapers-5.22.90.tar.xz";
-      sha256 = "1nlqabgd5w8q6ppflzrasy3xr12bnwngnbcyip44n7vm2r9ma853";
-      name = "plasma-workspace-wallpapers-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plasma-workspace-wallpapers-5.23.0.tar.xz";
+      sha256 = "153kd8ifcqyp7wqbzzpnh7dmlpyzlw2pa1p512f40g6h3rar6ja2";
+      name = "plasma-workspace-wallpapers-5.23.0.tar.xz";
     };
   };
   plymouth-kcm = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/plymouth-kcm-5.22.90.tar.xz";
-      sha256 = "0pkvqlhgk822ykgpf02dl4w6l8g2g7jdbsa2m64s5wfr06rsd8cs";
-      name = "plymouth-kcm-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/plymouth-kcm-5.23.0.tar.xz";
+      sha256 = "1cy9k8ija3g5n8731dn7grsv19w05nb9nn3c6dq6dxab65xlgjf9";
+      name = "plymouth-kcm-5.23.0.tar.xz";
     };
   };
   polkit-kde-agent = {
-    version = "1-5.22.90";
+    version = "1-5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/polkit-kde-agent-1-5.22.90.tar.xz";
-      sha256 = "0z5aarvj8057b3d5wfkr90as9lpx785223m9ahci577iax06nkp2";
-      name = "polkit-kde-agent-1-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/polkit-kde-agent-1-5.23.0.tar.xz";
+      sha256 = "1blww6y296a348nc2bwfcg7wc8skgn4lqx9b669gzydci4wqxl12";
+      name = "polkit-kde-agent-1-5.23.0.tar.xz";
     };
   };
   powerdevil = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/powerdevil-5.22.90.tar.xz";
-      sha256 = "0fmj8ak4c044hq7m2jv5j6vbzs4y4h7iz52xx1c5yh76fxpc2v4x";
-      name = "powerdevil-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/powerdevil-5.23.0.tar.xz";
+      sha256 = "0jshadhifpk1qv8038m61axzk3vrn7rv2lm7qkg936gbz9lhmfq6";
+      name = "powerdevil-5.23.0.tar.xz";
     };
   };
   qqc2-breeze-style = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/qqc2-breeze-style-5.22.90.tar.xz";
-      sha256 = "1km05fdravjhq9nh2yv1sh53kvd9a1ncny946msplv1lpih1d5fa";
-      name = "qqc2-breeze-style-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/qqc2-breeze-style-5.23.0.tar.xz";
+      sha256 = "08c7d788a0ixs9gc4badf4mkdlxfkw7dfxk022n4b279wj8d8d6c";
+      name = "qqc2-breeze-style-5.23.0.tar.xz";
     };
   };
   sddm-kcm = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/sddm-kcm-5.22.90.tar.xz";
-      sha256 = "1sdi76h28wik9yjj7m7v87imd4k00pp92sd22hv4yn5hzxqbmh87";
-      name = "sddm-kcm-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/sddm-kcm-5.23.0.tar.xz";
+      sha256 = "130rycg8kilmbqh03ny2nq7l73r1fnh9az2qcpmjrs5wcx59zh60";
+      name = "sddm-kcm-5.23.0.tar.xz";
     };
   };
   systemsettings = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/systemsettings-5.22.90.tar.xz";
-      sha256 = "05y969x8rf2bm87dsi70wniiq77zbsyxkzs3jc11yxn2qivinpnk";
-      name = "systemsettings-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/systemsettings-5.23.0.tar.xz";
+      sha256 = "139qvzd8ma2bx4l7pzf08ww721plywfls12fxj2f39k8xir594hb";
+      name = "systemsettings-5.23.0.tar.xz";
     };
   };
   xdg-desktop-portal-kde = {
-    version = "5.22.90";
+    version = "5.23.0";
     src = fetchurl {
-      url = "${mirror}/unstable/plasma/5.22.90/xdg-desktop-portal-kde-5.22.90.tar.xz";
-      sha256 = "1xxalwa6pvy6nv8amlj551yl37bm40sfm1mxnirnqdpbx0aybfn1";
-      name = "xdg-desktop-portal-kde-5.22.90.tar.xz";
+      url = "${mirror}/stable/plasma/5.23.0/xdg-desktop-portal-kde-5.23.0.tar.xz";
+      sha256 = "1zw3a5czn96qr152dsn290sqwpzx1yisr2a9mr96vnai9a18fj8l";
+      name = "xdg-desktop-portal-kde-5.23.0.tar.xz";
     };
   };
 }
