From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] kde/frameworks: 5.106 -> 5.107
Date: Sat, 10 Jun 2023 08:51:41 +0000
Message-ID: <236997.patch.00682408b17a@nixpkgs.nixlore.dev>
In-Reply-To: <236997@nixpkgs.nixlore.dev>
References: <236997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236997/commits/00682408b17a0762587e8ce00cf4d960a233025c
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 664 +++++++++---------
 2 files changed, 333 insertions(+), 333 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 32e208492594..b1f804135545 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.106/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.107/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index 253bde1a5930..7d3d6dae2985 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -4,667 +4,667 @@
 
 {
   attica = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/attica-5.106.0.tar.xz";
-      sha256 = "0kjpb26r6vgnl0pg1aaqya40zsp8mq9x1824r2zifb6g7b9061bc";
-      name = "attica-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/attica-5.107.0.tar.xz";
+      sha256 = "1y0kxrr0janlba0pris35kaf31y8xqjksj0f6vpmww63jz53rjzx";
+      name = "attica-5.107.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/baloo-5.106.0.tar.xz";
-      sha256 = "1g92hz28mh6i2jxnzcda5g0n6474xjaxkgn8a31yfwqaga7f2sjf";
-      name = "baloo-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/baloo-5.107.0.tar.xz";
+      sha256 = "0i3sfzx9hsypzpw28n913kcrvg4vy1sb8civx86jdggamxslwhz2";
+      name = "baloo-5.107.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/bluez-qt-5.106.0.tar.xz";
-      sha256 = "1k3ss4jdyslv6hnrg8zlwhx5795wlr3zaqg58y3jc0lfjvrq7sri";
-      name = "bluez-qt-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/bluez-qt-5.107.0.tar.xz";
+      sha256 = "0wffp7vsl9z6kdfgjga5kf7dj48nm5r5nd7whiw4s0g9h63b0aig";
+      name = "bluez-qt-5.107.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/breeze-icons-5.106.0.tar.xz";
-      sha256 = "18ih97058x0hc0rxaljwddjls5kqzxkhh705sn340gb63iyggvlr";
-      name = "breeze-icons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/breeze-icons-5.107.0.tar.xz";
+      sha256 = "0fhhpy34s05gx8nk7izc9ahdacbcl6yrfcr9q7k6825sngpmzck7";
+      name = "breeze-icons-5.107.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/extra-cmake-modules-5.106.0.tar.xz";
-      sha256 = "165m7kk7kqms57m951zckdl61x29h7wgabs7a5g4hdsxmkn5hks0";
-      name = "extra-cmake-modules-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/extra-cmake-modules-5.107.0.tar.xz";
+      sha256 = "1v9klrfi7m1228zysr1m6r5qrn8h6nkzgai6x40mjshydpasls9r";
+      name = "extra-cmake-modules-5.107.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/frameworkintegration-5.106.0.tar.xz";
-      sha256 = "0hb1a417r6s89s8086y40fa92qkbwj1w542n1hf5prdc90cxmxd7";
-      name = "frameworkintegration-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/frameworkintegration-5.107.0.tar.xz";
+      sha256 = "0j5aa4j4v5dix8r80n49ihkp6f0mmgx420h4adq9sb80hsm1c67q";
+      name = "frameworkintegration-5.107.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kactivities-5.106.0.tar.xz";
-      sha256 = "00bpj23iivnhn1kikqhvb0x44brcx6w5826n0bz7frpn3mwwdc04";
-      name = "kactivities-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kactivities-5.107.0.tar.xz";
+      sha256 = "0acv2grpq083289am1is012mjp8snsg7i57byw9qnniflwwrbdqr";
+      name = "kactivities-5.107.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kactivities-stats-5.106.0.tar.xz";
-      sha256 = "1jmdcx26b3m9sbphk0fqvclng8gcpjlijjm0m49sik34kz5ypjv2";
-      name = "kactivities-stats-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kactivities-stats-5.107.0.tar.xz";
+      sha256 = "1hp1ckmrjhmzx9ll2v974bf7hsccbpf76vlvxc47jl7b5x5l5337";
+      name = "kactivities-stats-5.107.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kapidox-5.106.0.tar.xz";
-      sha256 = "0cndjyps3k8zqmc17ydr87mdcbvl5gqs4rcixnlgcl6ql9ql312f";
-      name = "kapidox-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kapidox-5.107.0.tar.xz";
+      sha256 = "1gxzxpv6lhz0hdkzq4vlv5dv715bfpf3wvdd9a0hm1v75lgl8aap";
+      name = "kapidox-5.107.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/karchive-5.106.0.tar.xz";
-      sha256 = "15m5smli1v5ab2mi50f9rrxcjqv329ssjysy1aihn05vjj75l7pw";
-      name = "karchive-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/karchive-5.107.0.tar.xz";
+      sha256 = "0zsay002lsq5a8a9dqg97zzcv75rlbkklyv21qv8za7qk95vk378";
+      name = "karchive-5.107.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kauth-5.106.0.tar.xz";
-      sha256 = "00v5m91m2rs4wc20vrz9nl3pls7mpsv4rc89vcvk2hlc0m0kxbiw";
-      name = "kauth-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kauth-5.107.0.tar.xz";
+      sha256 = "1zwgvf1qhi2ls4lal735xgfgibk0q7h9x84v2s7zymww7fdpzg86";
+      name = "kauth-5.107.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kbookmarks-5.106.0.tar.xz";
-      sha256 = "0a1nyflm5xa3w92428my2rbg3v2mplacgskywgb61m3a5ba1accd";
-      name = "kbookmarks-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kbookmarks-5.107.0.tar.xz";
+      sha256 = "16gd3ijfpkvs5rzvk6bx8ydbz9dx0chv3m3zxxq4khcqbk8gmlah";
+      name = "kbookmarks-5.107.0.tar.xz";
     };
   };
   kcalendarcore = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcalendarcore-5.106.0.tar.xz";
-      sha256 = "01cnb31czw9vd41bkn65caxahpps43wrcvqllsyyn18wpiwdsy7l";
-      name = "kcalendarcore-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcalendarcore-5.107.0.tar.xz";
+      sha256 = "0iswnbl73in465kgwbn9n3rllw82nasc31897nqc9ifcs6x45msl";
+      name = "kcalendarcore-5.107.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcmutils-5.106.0.tar.xz";
-      sha256 = "1n18c7gs644rypzi27hzfw5y9wsrgflnyb343sfxjm5fmcycknnp";
-      name = "kcmutils-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcmutils-5.107.0.tar.xz";
+      sha256 = "1mahi2zxi3f8m45iynlgwxjz4g5aq0qg68sy7c85h6pvvg6dd626";
+      name = "kcmutils-5.107.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcodecs-5.106.0.tar.xz";
-      sha256 = "18sy6qk7lfl3cqfc9j7ajz3rphdab4x0q32sg2l1cxblww9l5pgm";
-      name = "kcodecs-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcodecs-5.107.0.tar.xz";
+      sha256 = "088jl5spmwm4ihmpgk17bsmkcjfn2323cypa12zrpcm4q1iqbc07";
+      name = "kcodecs-5.107.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcompletion-5.106.0.tar.xz";
-      sha256 = "06vzs7jkwcarf90nywpx743b48n84xb4zxky7fr9hphkw44xc9m5";
-      name = "kcompletion-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcompletion-5.107.0.tar.xz";
+      sha256 = "1xa9ckz9vhxb5m81m7hky68b96vfaq071vfhqs7zjaq9s9rn9ash";
+      name = "kcompletion-5.107.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kconfig-5.106.0.tar.xz";
-      sha256 = "0bahfmz0cp4i5p78yxhwjps9csji2fal5cgrgry1q7lpvgblwa85";
-      name = "kconfig-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kconfig-5.107.0.tar.xz";
+      sha256 = "04svxr0pckqwx1kkvzsbgcqk5m921x6hps7pk7gn4pi5lnyd95wn";
+      name = "kconfig-5.107.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kconfigwidgets-5.106.0.tar.xz";
-      sha256 = "0xlvixg7pjiaqw6yzgkqpyfrnrmsxnbpxvkngbx1l1aqn181bv05";
-      name = "kconfigwidgets-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kconfigwidgets-5.107.0.tar.xz";
+      sha256 = "0s608laxgdkzn33p0bb22yaa2w3brapbw4dcpnylc6rimdw8avgi";
+      name = "kconfigwidgets-5.107.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcontacts-5.106.0.tar.xz";
-      sha256 = "1m0zlw63b6i8bqq404amsdfgpdasgir8zvc0vd90vnkqb7vg5dz5";
-      name = "kcontacts-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcontacts-5.107.0.tar.xz";
+      sha256 = "17dhbzgizqv5g3qf4wsaf8jgragjfmcrly4c761x5l3c7vwwrjiv";
+      name = "kcontacts-5.107.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcoreaddons-5.106.0.tar.xz";
-      sha256 = "0z60gk1dg5q8brlpyqk3465gxf6v2h1rp1icv4k2fh7wv7850378";
-      name = "kcoreaddons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcoreaddons-5.107.0.tar.xz";
+      sha256 = "115g3qmfpirvvqj0a2jyi9lgpahw19wc9351mfc2gasj914fxfk4";
+      name = "kcoreaddons-5.107.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kcrash-5.106.0.tar.xz";
-      sha256 = "0jr4y7289h4jklzkkrx03l88rbsq8rpkkli0a03zl9jq5p9jd7jj";
-      name = "kcrash-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kcrash-5.107.0.tar.xz";
+      sha256 = "15gngmgridnxzz04f4mrw9c53l95qi9z3sj9wprlx9d0kgacs5sl";
+      name = "kcrash-5.107.0.tar.xz";
     };
   };
   kdav = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdav-5.106.0.tar.xz";
-      sha256 = "1amlg8vjh6r32vc330l57kvjnf55wyp9cy5bw28dbjavgxc0jcqp";
-      name = "kdav-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdav-5.107.0.tar.xz";
+      sha256 = "0vwv1b3vlz1gizwrj1x4hkdzbkc1vad2mih0qlbhwdlxnx6sb7ap";
+      name = "kdav-5.107.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdbusaddons-5.106.0.tar.xz";
-      sha256 = "05ycxaqbnf0065mmijxlbr9yiza3zrrsafn3h60pw7v8k5cb90w1";
-      name = "kdbusaddons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdbusaddons-5.107.0.tar.xz";
+      sha256 = "1f09xf4cm8qk4iklnr60yr2nm054ixnbh85diajbcm5j3v1y75jf";
+      name = "kdbusaddons-5.107.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdeclarative-5.106.0.tar.xz";
-      sha256 = "0fg42lxfs69jhc8pqilkhsmpjncq4akjmnlq9fwc07imlnqqjf65";
-      name = "kdeclarative-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdeclarative-5.107.0.tar.xz";
+      sha256 = "0m88i376jc4m80vlzz8wprg1cwvxvr4438n2i89jpz3nh63fsl6z";
+      name = "kdeclarative-5.107.0.tar.xz";
     };
   };
   kded = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kded-5.106.0.tar.xz";
-      sha256 = "1a16c7g4zd4cw51afpjkvhr5y11552nwslbcl4r57nix38lz6r1r";
-      name = "kded-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kded-5.107.0.tar.xz";
+      sha256 = "0fxpx3k9j8xnrwvqszj9m7s8vpdxjkz9jschc0m6pfqiqk7hhbyg";
+      name = "kded-5.107.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kdelibs4support-5.106.0.tar.xz";
-      sha256 = "1aww59z7i7dnmi5a93ifrrcc2maqd5h8wl3cf9sxp6rp3h56awff";
-      name = "kdelibs4support-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kdelibs4support-5.107.0.tar.xz";
+      sha256 = "13qccs1f26ap4q1naiyknvp0p746zw4439yj4m3p6c3jd25md57g";
+      name = "kdelibs4support-5.107.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kdesignerplugin-5.106.0.tar.xz";
-      sha256 = "1p55r35likclr88pmxw7jlvbfpyrc9xp3gx045j6i5z7dhl09dz0";
-      name = "kdesignerplugin-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kdesignerplugin-5.107.0.tar.xz";
+      sha256 = "0lxyfyyfs7ykdz201zlycphnpr9lf3qr61a1914a5rkxqczc93b8";
+      name = "kdesignerplugin-5.107.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdesu-5.106.0.tar.xz";
-      sha256 = "1vbm5lx5sl3cf65xx45pd77cl2m3g64d7x9h8q23f3dr7y4bvs5b";
-      name = "kdesu-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdesu-5.107.0.tar.xz";
+      sha256 = "12hma81sqirfb848vac6igs68vb982rk5pyj3ypnc7jn13jif43x";
+      name = "kdesu-5.107.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kdewebkit-5.106.0.tar.xz";
-      sha256 = "1h3q7x2lzd0cbxy1igchgyygjwg62n8w2m0p3bs93v78xfadz8ql";
-      name = "kdewebkit-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kdewebkit-5.107.0.tar.xz";
+      sha256 = "0dxnshx629az0dgpiy126by079x3gpxbhhg01z65c06dnlcjhl35";
+      name = "kdewebkit-5.107.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdnssd-5.106.0.tar.xz";
-      sha256 = "1fz89ix1kp7kjv54m4ks7vgrmr0qm2g1yqs4w1g8dr80fzd1fxhi";
-      name = "kdnssd-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdnssd-5.107.0.tar.xz";
+      sha256 = "1jnh3dx2yxf9pz09majdzms7n398zfard1ggjp19jqnpa51vap0m";
+      name = "kdnssd-5.107.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kdoctools-5.106.0.tar.xz";
-      sha256 = "0k7c96414j9n5li0ffrnh762vmxf03cnkg8x0539x45xivdlkcn6";
-      name = "kdoctools-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kdoctools-5.107.0.tar.xz";
+      sha256 = "0l0mf5hahn2s5yj7khqrxc8w1fxgwibbx5zz35s0xqaz7x4s0mlx";
+      name = "kdoctools-5.107.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kemoticons-5.106.0.tar.xz";
-      sha256 = "0kbv093c3xf2iyqpk49hsqqqz55q4k10dqk7fdz3ygwvjdv1r4mx";
-      name = "kemoticons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kemoticons-5.107.0.tar.xz";
+      sha256 = "0k1yjm8ybbhm55xh46hl2h6c4cqh4hq8sryc6pjjg1fh6a179y2n";
+      name = "kemoticons-5.107.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kfilemetadata-5.106.0.tar.xz";
-      sha256 = "1lijra8q6zp5hrc9hzaq70jx18azidljs3h8kn0j7wb480l4kcn5";
-      name = "kfilemetadata-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kfilemetadata-5.107.0.tar.xz";
+      sha256 = "1bcapkmz0zlbknl57byiyalrpk42gvgdycwq6jy9ij5p8m6z7d7d";
+      name = "kfilemetadata-5.107.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kglobalaccel-5.106.0.tar.xz";
-      sha256 = "005i4bq0a04nqs195ai55nm5cfajzlj1g15qn1fmx439hs9clz3m";
-      name = "kglobalaccel-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kglobalaccel-5.107.0.tar.xz";
+      sha256 = "1n4y6hwr53paabi4vlzsl8z82blrmvh3g3xhswdcw4dq6m1q4x58";
+      name = "kglobalaccel-5.107.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kguiaddons-5.106.0.tar.xz";
-      sha256 = "1mdqjklmfz9m1rkncrn621zmsmn96yaw82v8wbsnw1l6dhimf8r9";
-      name = "kguiaddons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kguiaddons-5.107.0.tar.xz";
+      sha256 = "1hc4k7vynxrvbrb66vw3la2ixhm96dz3basbwl6j6g6xlxn6wbxd";
+      name = "kguiaddons-5.107.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kholidays-5.106.0.tar.xz";
-      sha256 = "0p9vxapjmkpzm4v2wwh1xfk4n6p4fhq0qx58k1c4ml5x9kczsr8a";
-      name = "kholidays-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kholidays-5.107.0.tar.xz";
+      sha256 = "0b23lb2dqhnkizr3pa9bj2z6rq1613q3cyfh770pksfps7lp0mna";
+      name = "kholidays-5.107.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/khtml-5.106.0.tar.xz";
-      sha256 = "11ld9glmir11gg36lknppv71ipryw49rx5cb9mbvkakp3q78f992";
-      name = "khtml-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/khtml-5.107.0.tar.xz";
+      sha256 = "1zcms5h78nc0c69ah60lmjxq6ymb3213ya41hfx7q998dzd9fi9v";
+      name = "khtml-5.107.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/ki18n-5.106.0.tar.xz";
-      sha256 = "0k4vgg2k5hsx9sr6pjq0a1ji7l2q908hlxd0i6gzk74v4jrina7i";
-      name = "ki18n-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/ki18n-5.107.0.tar.xz";
+      sha256 = "1q4bbv14davg8pcxr1ngkbzk2q37m6lf2wzxiim7ydkm3giqzp8p";
+      name = "ki18n-5.107.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kiconthemes-5.106.0.tar.xz";
-      sha256 = "0sm28yn1wq5jyq6nq0kmjyqi53f9pkshvf9bs88rkb4m7yv5jkzb";
-      name = "kiconthemes-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kiconthemes-5.107.0.tar.xz";
+      sha256 = "0by44ra385kwj006l9jkqlpyqci79cspg3y41h3f0m4xpi4dn5sx";
+      name = "kiconthemes-5.107.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kidletime-5.106.0.tar.xz";
-      sha256 = "1x9n8zz7c4yndiv3jx8f8hscxxn4lcq1n949m6m6vj51a466ipx4";
-      name = "kidletime-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kidletime-5.107.0.tar.xz";
+      sha256 = "0b3plz0hkxw0i8kklv79mfbk79x6p1swz6ffs4dz04hj3cl9lh1v";
+      name = "kidletime-5.107.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kimageformats-5.106.0.tar.xz";
-      sha256 = "13qfg4r8qxhxsvlmpk0m2iqlv3cknk55qykqa58z7z4pxf53wgzv";
-      name = "kimageformats-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kimageformats-5.107.0.tar.xz";
+      sha256 = "1hfisk63anns3zsakgc4k4fhbx9ic2a4k75jxsmd337rdg9ql9cp";
+      name = "kimageformats-5.107.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kinit-5.106.0.tar.xz";
-      sha256 = "19fmg7lhrk4cjzrddgri4mx7hs06r9si7bw7x762sk794qj3jgxg";
-      name = "kinit-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kinit-5.107.0.tar.xz";
+      sha256 = "1p28m3cvifgdw1rjzqy5xbvyzq383yhr50bkq6xn6b12ar239znf";
+      name = "kinit-5.107.0.tar.xz";
     };
   };
   kio = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kio-5.106.0.tar.xz";
-      sha256 = "1dnc11cprs32rg57lmi2dlhs08jfi6n39i62cwnzk7qn49j9fbzd";
-      name = "kio-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kio-5.107.0.tar.xz";
+      sha256 = "1bj8mi112xh5zi56i84d96jdc2ji2h72rhl126kfj88chdb1hsj5";
+      name = "kio-5.107.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kirigami2-5.106.0.tar.xz";
-      sha256 = "0q7inx457klw55g3v2js1r0d50wd9jd73h2jq99l0sjad82djvzm";
-      name = "kirigami2-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kirigami2-5.107.0.tar.xz";
+      sha256 = "1jdr1i74f90wkjgfyd3ickxwcjmkn1y78v3ggybkrqfx7lvd3hzm";
+      name = "kirigami2-5.107.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kitemmodels-5.106.0.tar.xz";
-      sha256 = "055jznkg4gfkd39p10s115b696h7acfcc0vqdqdr4x1iv0l8z9r2";
-      name = "kitemmodels-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kitemmodels-5.107.0.tar.xz";
+      sha256 = "1bqiia07c4kbw89j0rw9dx7idflml7wr7sdkg9rmyq6hlpkamxdp";
+      name = "kitemmodels-5.107.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kitemviews-5.106.0.tar.xz";
-      sha256 = "1migbbxi163jxjw6i0n5xf6y086m0xszr7mjgpnb1i9mm4s8b8m8";
-      name = "kitemviews-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kitemviews-5.107.0.tar.xz";
+      sha256 = "05qbl1r0js6rxdgz9ym6kpv3rlq4prxy121f8z0c224vivp0qinm";
+      name = "kitemviews-5.107.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kjobwidgets-5.106.0.tar.xz";
-      sha256 = "0wgyis5xramhk3rrmva0zi1kyndvk36xahc6sycq51ca9mzkq0sk";
-      name = "kjobwidgets-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kjobwidgets-5.107.0.tar.xz";
+      sha256 = "14kbj31ghmx2wsl79dmgvkfzxlbrpds1z12mj6z91665vrmspq96";
+      name = "kjobwidgets-5.107.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kjs-5.106.0.tar.xz";
-      sha256 = "0jajzndp470vqh0d4yli8yvkjg1i95j6wxf6zs7yjqzq7xdjkgw2";
-      name = "kjs-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kjs-5.107.0.tar.xz";
+      sha256 = "0d985bsvrqbfj068l3si3z0a6b9m6xz4zm6k3p7qh4382blb8dka";
+      name = "kjs-5.107.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kjsembed-5.106.0.tar.xz";
-      sha256 = "0ghmdlwgbf3la8kc9303yc4ababi45ynw7z6xf7p5shvzlk6k109";
-      name = "kjsembed-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kjsembed-5.107.0.tar.xz";
+      sha256 = "1aridyby0aiakqsn58575hajhh8il5w48n41dh4ng6ax86d4jvkj";
+      name = "kjsembed-5.107.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kmediaplayer-5.106.0.tar.xz";
-      sha256 = "15923qbs74xkzawwa8qlplzpaal252hiapmngiirvaf7xbkik0k5";
-      name = "kmediaplayer-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kmediaplayer-5.107.0.tar.xz";
+      sha256 = "1m0iik73qia33yvpkirn3f8vpmwxyz69gaddxm2ac0n0xjznxrmj";
+      name = "kmediaplayer-5.107.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/knewstuff-5.106.0.tar.xz";
-      sha256 = "02kwz5axahvrnzccxifp720bqvdcb5c15lqb7s9bkydcbmb6x3cx";
-      name = "knewstuff-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/knewstuff-5.107.0.tar.xz";
+      sha256 = "16zjjamp2myb45v4wm6k00h9ghp7rgszjdb3ph1sh9fm86x3bnbq";
+      name = "knewstuff-5.107.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/knotifications-5.106.0.tar.xz";
-      sha256 = "16la3ylz7lfhkara3rlx7yx8b1sfwi6n9z3vrin9qrg9pqlxn96g";
-      name = "knotifications-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/knotifications-5.107.0.tar.xz";
+      sha256 = "0xigm6cgsdfa74nn4p3f66xfi4rkb1ynmisbf3bh6kf58rq4f7gf";
+      name = "knotifications-5.107.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/knotifyconfig-5.106.0.tar.xz";
-      sha256 = "100pavdyxywqci13dh5pryg955xjxdwy28k4fgri7cqr6hp8mndm";
-      name = "knotifyconfig-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/knotifyconfig-5.107.0.tar.xz";
+      sha256 = "0ydjxyalmx4364m2idmqahzyb351mq4bi1jf7ibs934lra7mdwg8";
+      name = "knotifyconfig-5.107.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kpackage-5.106.0.tar.xz";
-      sha256 = "0k1zw5jn9rg4hqpcbrmvqchd57ckzw1fpks4csnyjav4crf2j9d2";
-      name = "kpackage-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kpackage-5.107.0.tar.xz";
+      sha256 = "1ch4qj1sjwsf56ywqgns9ka07lc4dcw0j5hr75pibdvaap0n1bph";
+      name = "kpackage-5.107.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kparts-5.106.0.tar.xz";
-      sha256 = "19npas4ww61zd9j2hx19dbpm2041rq2i80ybf815k6sx2yz4ac38";
-      name = "kparts-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kparts-5.107.0.tar.xz";
+      sha256 = "1yx9iyd9r740hph24mc96gfql0vdd5s4mrixyk0lr3lj8j35bf00";
+      name = "kparts-5.107.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kpeople-5.106.0.tar.xz";
-      sha256 = "0n3v3l7k0xyl7p6yj74vh220nrxv0c3b6s1cmq6n8cr1j93203iy";
-      name = "kpeople-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kpeople-5.107.0.tar.xz";
+      sha256 = "18hr9ci9qbgrwds44knv1xcqxi71b04bw4xh3v1h2sw44srnwplj";
+      name = "kpeople-5.107.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kplotting-5.106.0.tar.xz";
-      sha256 = "11fpccs0ljm8rgxbgsbw9x2pgs9l1km8x0i7bj8cdm5mvaimxif7";
-      name = "kplotting-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kplotting-5.107.0.tar.xz";
+      sha256 = "0gnk1rsrznmyq11f3r9i5pgfb9szscyhif1x0pns1qj24ax3sv2c";
+      name = "kplotting-5.107.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kpty-5.106.0.tar.xz";
-      sha256 = "1wig5mkgmi4gkvwd5xzcq4yna8rj6sqfpdsr0xd618qhijr6s6lc";
-      name = "kpty-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kpty-5.107.0.tar.xz";
+      sha256 = "1y0k92p8j3hpi6si3lqlvh121v8wqybqxhqkf3ygqhld23scazlh";
+      name = "kpty-5.107.0.tar.xz";
     };
   };
   kquickcharts = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kquickcharts-5.106.0.tar.xz";
-      sha256 = "1s44gxgqwb6ry9v4277i26pcv264xw6s9c9n5amynjk3pvfavcd4";
-      name = "kquickcharts-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kquickcharts-5.107.0.tar.xz";
+      sha256 = "1xxrnkxxc8rjvy15zdp3fgiwrfzf67ib7jaxlax8f1s74mr76b4l";
+      name = "kquickcharts-5.107.0.tar.xz";
     };
   };
   kross = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kross-5.106.0.tar.xz";
-      sha256 = "0pvbmywjw9rmafk5cpap4yib7lgayqb325zbid28aiaydi3ksc2y";
-      name = "kross-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kross-5.107.0.tar.xz";
+      sha256 = "13myij7bx0id6vrwnrimfgjq3dwjw5rnpdpg09iawbzjx9yaq3iz";
+      name = "kross-5.107.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/krunner-5.106.0.tar.xz";
-      sha256 = "02q0dcmmax47fc049zbfbrmvjhfpkmin5kfg8h26kpplhfxil4q5";
-      name = "krunner-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/krunner-5.107.0.tar.xz";
+      sha256 = "06r27jmhqjifpv7fkyhin8qdygf3qzgmz2n34sa366qk5h1fij3m";
+      name = "krunner-5.107.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kservice-5.106.0.tar.xz";
-      sha256 = "0grpkk98l9g0f49c1vnrk3l19k1468a4lj2zkzr09sk1mrwvz18l";
-      name = "kservice-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kservice-5.107.0.tar.xz";
+      sha256 = "0bgr2jv11cjfb5fkq5ki39xin3kjqk0jbrjg419pay8xj90nsgq6";
+      name = "kservice-5.107.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/ktexteditor-5.106.0.tar.xz";
-      sha256 = "11jz2zsyb0nk4c7mjqcbkb5gfgzwm9dc6am7wjlzf16l2l2xr3f3";
-      name = "ktexteditor-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/ktexteditor-5.107.0.tar.xz";
+      sha256 = "165wrv5bdmixczcf1jr0j06fh31n5rchq24d4856p18vl56wg4cg";
+      name = "ktexteditor-5.107.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/ktextwidgets-5.106.0.tar.xz";
-      sha256 = "1bd8cdxjp97a4y6548igpzc49q60iiqhaycnxjz5v23zx9ggrqjg";
-      name = "ktextwidgets-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/ktextwidgets-5.107.0.tar.xz";
+      sha256 = "1yx0dlvz5ssn5wqpx606vrzdfq14akpvmlayg41sx6hs4xzv0rjy";
+      name = "ktextwidgets-5.107.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kunitconversion-5.106.0.tar.xz";
-      sha256 = "10dyn84lffwh6j3qhp1sl1dggsmci577jggsrqp7xlxkjpm1l1xj";
-      name = "kunitconversion-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kunitconversion-5.107.0.tar.xz";
+      sha256 = "1y96gqkh7qvs37kb4f0gcqx2f2ilgcryxvcyfbngp3l4fpnvxxaw";
+      name = "kunitconversion-5.107.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kwallet-5.106.0.tar.xz";
-      sha256 = "1n2mbd17d22k8jf53m8igrnvqdfsv97bd4scf32s976ij3rdx58l";
-      name = "kwallet-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kwallet-5.107.0.tar.xz";
+      sha256 = "0xqx3gvqbgjvbp362wr0d42p4wcvwk0f5gqib8qa6zik3w0nly9f";
+      name = "kwallet-5.107.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kwayland-5.106.0.tar.xz";
-      sha256 = "0mjzhqcwaaz3269fw5r8i8lv7w0zg9sp3qzkbbbd6kls8pn8mxry";
-      name = "kwayland-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kwayland-5.107.0.tar.xz";
+      sha256 = "0j8hjv9v2yxn922xd1lxlx017c658w2zs3ah0f343sl8cwbj2p45";
+      name = "kwayland-5.107.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kwidgetsaddons-5.106.0.tar.xz";
-      sha256 = "1k0qs5pl2ca52ywaxnkpahshj5h7yvfpsr1ydd2a7bniciqvw0dp";
-      name = "kwidgetsaddons-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kwidgetsaddons-5.107.0.tar.xz";
+      sha256 = "1jc7x0n1052pykmps3mpb06jj2pyyvcv0f5v2qymbxf36fcrp88g";
+      name = "kwidgetsaddons-5.107.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kwindowsystem-5.106.0.tar.xz";
-      sha256 = "032836xkybmf3fx39vp535j0cnaxfy65f5ky5w189j6haqjl6w9k";
-      name = "kwindowsystem-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kwindowsystem-5.107.0.tar.xz";
+      sha256 = "07lkqqzbgnx6v4fzrcdi5xwznxs21rgg96j8ghs6s3zph8y7ram3";
+      name = "kwindowsystem-5.107.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/kxmlgui-5.106.0.tar.xz";
-      sha256 = "1ahqgya1mlys6s1c9h15rw421fh04brlv740qqi5kjvg5h69ibs4";
-      name = "kxmlgui-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/kxmlgui-5.107.0.tar.xz";
+      sha256 = "1rc420zlmiivb4x00dlr9z8035crw974gviwzs6xag1v9j022j2b";
+      name = "kxmlgui-5.107.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/portingAids/kxmlrpcclient-5.106.0.tar.xz";
-      sha256 = "1zrmc9xiwrdf4l8h4p1lmp3nls40p1878xxvyj34ba7yiylh4a1r";
-      name = "kxmlrpcclient-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/portingAids/kxmlrpcclient-5.107.0.tar.xz";
+      sha256 = "0yfbbqkwbrfsanwf0kph5d81xyply17swxmnz5w5qwasdhk19chc";
+      name = "kxmlrpcclient-5.107.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/modemmanager-qt-5.106.0.tar.xz";
-      sha256 = "14d4xyn8fhwf6ci0mmydcb31p6d0drr6484z08nillbvy5w075bv";
-      name = "modemmanager-qt-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/modemmanager-qt-5.107.0.tar.xz";
+      sha256 = "0ff4sq4wq12qdrkb53wbnjdsccarf8bl6kpv831q0jhhbv06xpy1";
+      name = "modemmanager-qt-5.107.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/networkmanager-qt-5.106.0.tar.xz";
-      sha256 = "07cygd6zx8c7rggf796n1apnrsfmqc87sj7sy78ibkzjhxwxpar6";
-      name = "networkmanager-qt-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/networkmanager-qt-5.107.0.tar.xz";
+      sha256 = "0zqrsgq68n5wdw06sq75sgk63by41lr24dink6gkh8r0yqzgspv9";
+      name = "networkmanager-qt-5.107.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/oxygen-icons5-5.106.0.tar.xz";
-      sha256 = "11jhqr4g87cbmsirb3ydi1iz1fknks6l91mim1263xzbr89q3k1d";
-      name = "oxygen-icons5-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/oxygen-icons5-5.107.0.tar.xz";
+      sha256 = "1l6glxkq62lzpzr6hvqwn3xb4jfw79w69nwjbbs5imbxndcrmz9s";
+      name = "oxygen-icons5-5.107.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/plasma-framework-5.106.0.tar.xz";
-      sha256 = "0749jc4cjq3l5pg63dn6kbf4sc5sq7czq2jkhqixbcwfgqhy1csc";
-      name = "plasma-framework-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/plasma-framework-5.107.0.tar.xz";
+      sha256 = "0ahgpwmaz2nnyg4qwf8ppdk70a718v65ldk8si6gvglf95daalv0";
+      name = "plasma-framework-5.107.0.tar.xz";
     };
   };
   prison = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/prison-5.106.0.tar.xz";
-      sha256 = "1nrvcjq2wr5v0zppvsb028vj664c5lbhd2plbgkjdgfrvqlm3c4g";
-      name = "prison-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/prison-5.107.0.tar.xz";
+      sha256 = "172alrpknjnc97ds1dizwgki40z82p1vzld2gib6pwykgzgjww6c";
+      name = "prison-5.107.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/purpose-5.106.0.tar.xz";
-      sha256 = "1nkj1cy5xyd2ycarx41m40k88wldrskk4kyyv71hapnir56l77w1";
-      name = "purpose-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/purpose-5.107.0.tar.xz";
+      sha256 = "0b4x7x3kia5vn913mzfk0k0f0lhf0gpc3kjsw9pgy1mna8dg7kcr";
+      name = "purpose-5.107.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/qqc2-desktop-style-5.106.0.tar.xz";
-      sha256 = "1ccxkvrrm8762al7d4c8y4zrskc5cvbs48irq9ib5pjfmpazxbns";
-      name = "qqc2-desktop-style-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/qqc2-desktop-style-5.107.0.tar.xz";
+      sha256 = "0hpjy5w72hzihc7famdjj5arac8fw0d149iqpywldyzhk6bnrfaw";
+      name = "qqc2-desktop-style-5.107.0.tar.xz";
     };
   };
   solid = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/solid-5.106.0.tar.xz";
-      sha256 = "1bsqsandxllxynryvjm2r1fragxzjf9apjk9dc8za3hghnmcl6j7";
-      name = "solid-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/solid-5.107.0.tar.xz";
+      sha256 = "1w5b62hx8icjz8wkhkn0mhaykdm4mglf6d8qh759160v85fi2ia2";
+      name = "solid-5.107.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/sonnet-5.106.0.tar.xz";
-      sha256 = "1z8f507cd0ghwxxvazrzzi4yhv56r955k1nn8c4h1y42vnd43bfb";
-      name = "sonnet-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/sonnet-5.107.0.tar.xz";
+      sha256 = "0ix7jqjdlcd4jksrvgy5whpbl0i2ljs7pxkm9f8yg2pm3h5clgda";
+      name = "sonnet-5.107.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/syndication-5.106.0.tar.xz";
-      sha256 = "17zpspii7ng1z1pkfh82v66585mkjrpbrbh5d9gjjwqgf35ky3fh";
-      name = "syndication-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/syndication-5.107.0.tar.xz";
+      sha256 = "0jpqn34za7q62f8x2njyggq52h9riljr053ng25ykqvp3z2khk95";
+      name = "syndication-5.107.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/syntax-highlighting-5.106.0.tar.xz";
-      sha256 = "018wkf0xg3byzf297vd15fh5jnalv2myx7djx4vq67slpfiy706d";
-      name = "syntax-highlighting-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/syntax-highlighting-5.107.0.tar.xz";
+      sha256 = "1narmiqlmgnhzxbwmcm4si8w684q3fdp4zh25w0kvwdvxvlx2bk7";
+      name = "syntax-highlighting-5.107.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.106.0";
+    version = "5.107.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.106/threadweaver-5.106.0.tar.xz";
-      sha256 = "1xhy2q5a5bjwl8vfy9k061vrq226g8bqxkrcp35acbkgl933chvq";
-      name = "threadweaver-5.106.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.107/threadweaver-5.107.0.tar.xz";
+      sha256 = "1wis770hbmzq920fnfg0pvz35bf4abbkkbnx7za9f89b7jpzmi66";
+      name = "threadweaver-5.107.0.tar.xz";
     };
   };
 }
