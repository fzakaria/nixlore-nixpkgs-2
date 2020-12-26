From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/40] kde-applications: 20.08.3 -> 20.12.0
Date: Sat, 26 Dec 2020 21:04:41 +0000
Message-ID: <107666.patch.cd37f6b6bfc2@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/cd37f6b6bfc2da40e65c209c5ca1921a97ccec29
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/kde/fetch.sh |    2 +-
 pkgs/applications/kde/srcs.nix | 1810 +++++++++++++++++---------------
 2 files changed, 938 insertions(+), 874 deletions(-)

diff --git a/pkgs/applications/kde/fetch.sh b/pkgs/applications/kde/fetch.sh
index e3bba77f9728..8cb42c9269c9 100644
--- a/pkgs/applications/kde/fetch.sh
+++ b/pkgs/applications/kde/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.kde.org/stable/release-service/20.08.3/src -A '*.tar.xz' )
+WGET_ARGS=( http://download.kde.org/stable/release-service/20.12.0/src/ )
diff --git a/pkgs/applications/kde/srcs.nix b/pkgs/applications/kde/srcs.nix
index 5ff13eaf2408..a4eeed1d6298 100644
--- a/pkgs/applications/kde/srcs.nix
+++ b/pkgs/applications/kde/srcs.nix
@@ -1,1734 +1,1798 @@
 # DO NOT EDIT! This file is generated automatically.
-# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/kde
+# Command: ./maintainers/scripts/fetch-kde-qt.sh pkgs/applications/kde/
 { fetchurl, mirror }:
 
 {
   akonadi = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-20.08.3.tar.xz";
-      sha256 = "1hwaan45cyw2nmfmdp5pbhvm00xdxy9la68ms3sa8a67zcsfljhl";
-      name = "akonadi-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-20.12.0.tar.xz";
+      sha256 = "37318b79992264e996d8afa14fa332e984a60e3a31de36f6da03ca395c2e6813";
+      name = "akonadi-20.12.0.tar.xz";
     };
   };
   akonadi-calendar = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-calendar-20.08.3.tar.xz";
-      sha256 = "18rwvn5i6i4ng335rxpwx3a2m4vyq96w9m3fa1gvmr8ls7vkaqrk";
-      name = "akonadi-calendar-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-calendar-20.12.0.tar.xz";
+      sha256 = "6171a6b6e7e20f4de5744fb514dd3ae804871c9fe93b92cf01cc978353992821";
+      name = "akonadi-calendar-20.12.0.tar.xz";
     };
   };
   akonadi-calendar-tools = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-calendar-tools-20.08.3.tar.xz";
-      sha256 = "1pnm3xi26bnbjmnv9zwi9w5rkr1pdry50hzy3gxw7b0g11zz036w";
-      name = "akonadi-calendar-tools-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-calendar-tools-20.12.0.tar.xz";
+      sha256 = "22ef277ebffd6147fe8b1d2562818b39a5aca1c78682c116ae3de6193b8e367e";
+      name = "akonadi-calendar-tools-20.12.0.tar.xz";
     };
   };
   akonadiconsole = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadiconsole-20.08.3.tar.xz";
-      sha256 = "061r0p9pj22x0hiz6piz4vramll3w5xy92sx8nfhcp2gmnvj9890";
-      name = "akonadiconsole-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadiconsole-20.12.0.tar.xz";
+      sha256 = "f34c5e7ec4b5c11d5dec7cda40d3a36d00916916ad924c1ae455ce51a3b8bd43";
+      name = "akonadiconsole-20.12.0.tar.xz";
     };
   };
   akonadi-contacts = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-contacts-20.08.3.tar.xz";
-      sha256 = "18n9x41fmh4q9q9lfv882iwk6j1hvgpl11y4qn873vwr9sdrcf4s";
-      name = "akonadi-contacts-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-contacts-20.12.0.tar.xz";
+      sha256 = "1e4d21c2897596db2f5d3b21a830c9ea9f247142bc4338013010db471f4c31bd";
+      name = "akonadi-contacts-20.12.0.tar.xz";
     };
   };
   akonadi-import-wizard = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-import-wizard-20.08.3.tar.xz";
-      sha256 = "0gny0rxvyks5w4rdb73ly06lyvz7kcfvff1268bn6i96xr83kmim";
-      name = "akonadi-import-wizard-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-import-wizard-20.12.0.tar.xz";
+      sha256 = "dc9e87635312c641606dd42c24cc790c2d7de0b340474554ce907de8fcb1af7d";
+      name = "akonadi-import-wizard-20.12.0.tar.xz";
     };
   };
   akonadi-mime = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-mime-20.08.3.tar.xz";
-      sha256 = "12ps633y64mj72iryd9z2nmrf7lxbkqj7xnzj28549cvg6jizgl7";
-      name = "akonadi-mime-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-mime-20.12.0.tar.xz";
+      sha256 = "bf6d0a4dd15c26bdffb4b20d6de3ca35fa5e09440c0e02f6206941d45154885b";
+      name = "akonadi-mime-20.12.0.tar.xz";
     };
   };
   akonadi-notes = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-notes-20.08.3.tar.xz";
-      sha256 = "1z90r37lqc7ydmily730idd4s8rcbr6i3a8x9m647snbala16z36";
-      name = "akonadi-notes-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-notes-20.12.0.tar.xz";
+      sha256 = "d6237903b79d31e0a685d955c77fc216ce3ac0fcefeaec3e9326ad80d008eccd";
+      name = "akonadi-notes-20.12.0.tar.xz";
     };
   };
   akonadi-search = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akonadi-search-20.08.3.tar.xz";
-      sha256 = "0izpkvjybp6r79rai0p5j74bm0f8ksgsl3z34ggb51j6vj9rla7h";
-      name = "akonadi-search-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akonadi-search-20.12.0.tar.xz";
+      sha256 = "1e5c3d22c412e25e4a93a0ab02bd94bd652965752d9001aa87ca10596766061c";
+      name = "akonadi-search-20.12.0.tar.xz";
     };
   };
   akregator = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/akregator-20.08.3.tar.xz";
-      sha256 = "1gqh820s5by3r9lz7r16r0krh916idsks6sgy26hcrwfmva45wn5";
-      name = "akregator-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/akregator-20.12.0.tar.xz";
+      sha256 = "5d4ddbbbb4d19f8d443f6c8a69372d0635960b41bf8735247f45ff8af3f995c3";
+      name = "akregator-20.12.0.tar.xz";
     };
   };
   analitza = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/analitza-20.08.3.tar.xz";
-      sha256 = "16s6kjyclj73lq8z8mvrbsl75h1nrnv7syp6wpip6gvfs5ynai90";
-      name = "analitza-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/analitza-20.12.0.tar.xz";
+      sha256 = "dda39c7ffbb8c47e8b6ff4682948e68be2ea382c16f3f4bb4c1484631eb3a4cb";
+      name = "analitza-20.12.0.tar.xz";
     };
   };
   ark = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ark-20.08.3.tar.xz";
-      sha256 = "03kwjp2nj570k9ph8bgj042sjj4x0h9jwv8nwx0pfpcxkgxv5pzy";
-      name = "ark-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ark-20.12.0.tar.xz";
+      sha256 = "b7bc762eca2f2cd9dc13ca583291133cec3c4f08ab72779a59b54c5d6e4e45b7";
+      name = "ark-20.12.0.tar.xz";
     };
   };
   artikulate = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/artikulate-20.08.3.tar.xz";
-      sha256 = "0bx97qi6zi7jmlzm3g7qamnzg0966g4w9xpskbxbr4cgjr312x19";
-      name = "artikulate-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/artikulate-20.12.0.tar.xz";
+      sha256 = "5ea01243ea3c3e8054aa0746a4872e6f2a99a8709376b1b9646a2314a412fca4";
+      name = "artikulate-20.12.0.tar.xz";
     };
   };
   audiocd-kio = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/audiocd-kio-20.08.3.tar.xz";
-      sha256 = "01n4nyda7l7by1nyx2sgxdl8qkdfndk0w6hj0qc6a7fllcfj5cpb";
-      name = "audiocd-kio-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/audiocd-kio-20.12.0.tar.xz";
+      sha256 = "aa91bbdca10a14a3bd4758d4b2b1d1bed9ed3073bf216845ec174f9378f2c872";
+      name = "audiocd-kio-20.12.0.tar.xz";
     };
   };
   baloo-widgets = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/baloo-widgets-20.08.3.tar.xz";
-      sha256 = "0ciidrsvwc3ppxhw7w5116q4lfbsvij9jsvyzm292pmjln2vikrg";
-      name = "baloo-widgets-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/baloo-widgets-20.12.0.tar.xz";
+      sha256 = "9af708f4749effb02a87ef37decb3bd3cfe1365521290a49093f86da93dd1aa2";
+      name = "baloo-widgets-20.12.0.tar.xz";
     };
   };
   blinken = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/blinken-20.08.3.tar.xz";
-      sha256 = "1gfw0w66nm3sx81bnr0p0yz1bhjj63lvd3cr86x3b2pny5rcw1da";
-      name = "blinken-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/blinken-20.12.0.tar.xz";
+      sha256 = "62fbe9d032bdda4dce5f5cb73b59dbef5baff324cbd45b4cb35e3e0e19695b1e";
+      name = "blinken-20.12.0.tar.xz";
     };
   };
   bomber = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/bomber-20.08.3.tar.xz";
-      sha256 = "1nw1a9cf0nqgk00hvzcqch3bl97lx6bih0wsax5q0z1kzwlz0kgr";
-      name = "bomber-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/bomber-20.12.0.tar.xz";
+      sha256 = "4abc6b8a9b99fcaee01e5b519307145950b1ac2b12c48bdf1afdc9904ae54cba";
+      name = "bomber-20.12.0.tar.xz";
     };
   };
   bovo = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/bovo-20.08.3.tar.xz";
-      sha256 = "06pbivyvfgjx6zkadvwfwnrg9vjy4rf52k2a74qjcnl2ms16sr1g";
-      name = "bovo-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/bovo-20.12.0.tar.xz";
+      sha256 = "1ff3609c1d2c1a7afd9d87b27bb5b78f83df7fc221f8ac86aa1d546306530ba3";
+      name = "bovo-20.12.0.tar.xz";
     };
   };
   calendarsupport = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/calendarsupport-20.08.3.tar.xz";
-      sha256 = "09w06n745764fs440nh0piy5sahfn50kh3zrljhgzadcij6165vd";
-      name = "calendarsupport-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/calendarsupport-20.12.0.tar.xz";
+      sha256 = "2a8fa770904c81d1f9452f2782507263c2ee8a07a5affc3ef847ea89335ed31b";
+      name = "calendarsupport-20.12.0.tar.xz";
     };
   };
   cantor = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/cantor-20.08.3.tar.xz";
-      sha256 = "1njqycx0v3zq5mdcvfdfgxs8vgl01v80s27qgapsxxrgr9hgxbhl";
-      name = "cantor-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/cantor-20.12.0.tar.xz";
+      sha256 = "d8fd85639c86d7cd1826f1278b913c1aa45f4e4fd9eff6890441d5de3578a5aa";
+      name = "cantor-20.12.0.tar.xz";
     };
   };
   cervisia = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/cervisia-20.08.3.tar.xz";
-      sha256 = "1bsc72kxcmzx25408ngzqzj4a0168vqfr3a2gvmm6d8klbgpm3gv";
-      name = "cervisia-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/cervisia-20.12.0.tar.xz";
+      sha256 = "a3e8b6aad1792f27d9fba69bc2abf2c84118f9667f0abf693892bccf5325f49c";
+      name = "cervisia-20.12.0.tar.xz";
     };
   };
   dolphin = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/dolphin-20.08.3.tar.xz";
-      sha256 = "107n763qix95b1hgy86hddpj9x2clzhaiw8q8yjn9lzj1rz5facx";
-      name = "dolphin-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/dolphin-20.12.0.tar.xz";
+      sha256 = "02b384e85b00aaaf1b4efd7ee7ca9d2f98991b850aa3645b7161219e9087ccd3";
+      name = "dolphin-20.12.0.tar.xz";
     };
   };
   dolphin-plugins = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/dolphin-plugins-20.08.3.tar.xz";
-      sha256 = "0fmay0sycfj9s7zyxbldgcal5lj2psi0n9zrgq812s5qr4rb5c8c";
-      name = "dolphin-plugins-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/dolphin-plugins-20.12.0.tar.xz";
+      sha256 = "1f1124f89540e19f6d17723fc6d779428736acc2cfcb82c38b547141eca5942f";
+      name = "dolphin-plugins-20.12.0.tar.xz";
     };
   };
   dragon = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/dragon-20.08.3.tar.xz";
-      sha256 = "14qsb7h8w58i9jsh1gpcj8pwjgy7y3mqfy51hca82yrd82z5b9rn";
-      name = "dragon-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/dragon-20.12.0.tar.xz";
+      sha256 = "4462fd75fde78dc8a7c97d2e93e502902d6076c2f2d78021354b359ed4a07c24";
+      name = "dragon-20.12.0.tar.xz";
     };
   };
   elisa = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/elisa-20.08.3.tar.xz";
-      sha256 = "0893nbj0jsapnfd09cp961k2m7lq6sjvzynpa4hfp9ch1jbc912c";
-      name = "elisa-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/elisa-20.12.0.tar.xz";
+      sha256 = "0e1bed3836da289361b9a9616caadf24479e184e6b8918747567b46535058508";
+      name = "elisa-20.12.0.tar.xz";
     };
   };
   eventviews = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/eventviews-20.08.3.tar.xz";
-      sha256 = "158j5g3i0wbbxpg9jmr50dvbpms4c4vgcnpmn3b3vfbszzwsy6rg";
-      name = "eventviews-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/eventviews-20.12.0.tar.xz";
+      sha256 = "0188442796414e1a61aa75b0dbd0dfd11d001d3f82aee05f3a7ad6cdcdff336e";
+      name = "eventviews-20.12.0.tar.xz";
     };
   };
   ffmpegthumbs = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ffmpegthumbs-20.08.3.tar.xz";
-      sha256 = "186hpq949r3xx2a64nqjy4pcn67d6kdvsy80zr238lgb9qqcqygi";
-      name = "ffmpegthumbs-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ffmpegthumbs-20.12.0.tar.xz";
+      sha256 = "e4440887c7104ebb56b05bcf9a8b66e7430d838cf6894767a46c6952f6e0a259";
+      name = "ffmpegthumbs-20.12.0.tar.xz";
     };
   };
   filelight = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/filelight-20.08.3.tar.xz";
-      sha256 = "1jljsnjdhnqphh1kanj6hi2rswq3i9119iah1j33jy5pladcyf5q";
-      name = "filelight-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/filelight-20.12.0.tar.xz";
+      sha256 = "445197abf17e03f0fcfb70b8be3d8e5b5eb5a7dfafc8fbc3177bd9f860781354";
+      name = "filelight-20.12.0.tar.xz";
     };
   };
   granatier = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/granatier-20.08.3.tar.xz";
-      sha256 = "195bc2rcz11v76c0cwa9mb7rfixjn7sb0a52wrzz0sf9624m0rcs";
-      name = "granatier-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/granatier-20.12.0.tar.xz";
+      sha256 = "e617de534aa59766c910f19232b8d44721eaab145c26d11cb5772ca6fc3fd0bb";
+      name = "granatier-20.12.0.tar.xz";
     };
   };
   grantlee-editor = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/grantlee-editor-20.08.3.tar.xz";
-      sha256 = "1k2rdicd68jdk3pazyn3q0vj99n0vnkpzkrnacpymkjy85cjgrv9";
-      name = "grantlee-editor-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/grantlee-editor-20.12.0.tar.xz";
+      sha256 = "7e48495bdc76ebcb037a8cc44a31d6583e0d6f247d630b7e1f4d46b66e1f7474";
+      name = "grantlee-editor-20.12.0.tar.xz";
     };
   };
   grantleetheme = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/grantleetheme-20.08.3.tar.xz";
-      sha256 = "07b7v5v2vyz3vyj1jjzryzaak8bbqg8a2caxwb6s7cwhy19y6my5";
-      name = "grantleetheme-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/grantleetheme-20.12.0.tar.xz";
+      sha256 = "0cfa0cb1f169e60c77a5a62551a1e9f7f31a2f4caea13f129420cfa314cd141c";
+      name = "grantleetheme-20.12.0.tar.xz";
     };
   };
   gwenview = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/gwenview-20.08.3.tar.xz";
-      sha256 = "09mwp3z97hgd7c15w0hz8k61qn5icb81rj27nxzy877ph1xnrixc";
-      name = "gwenview-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/gwenview-20.12.0.tar.xz";
+      sha256 = "343b0e0fa00631f837a3b11c973197d372b0588b0450fe0b8067b56a21ab39e1";
+      name = "gwenview-20.12.0.tar.xz";
     };
   };
   incidenceeditor = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/incidenceeditor-20.08.3.tar.xz";
-      sha256 = "15kkl8z1nig9qyxfrq54c3sqh1xs1lzlbm5rphj34y0yb8dbn8kx";
-      name = "incidenceeditor-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/incidenceeditor-20.12.0.tar.xz";
+      sha256 = "2e07739795a0c32039c3ee087723df4e613829897aa8ed71e3ce4156dd11f16a";
+      name = "incidenceeditor-20.12.0.tar.xz";
+    };
+  };
+  itinerary = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/itinerary-20.12.0.tar.xz";
+      sha256 = "65cc8b8937d39523cbc1689d41311266f460938533b49433c1467302ac4a201b";
+      name = "itinerary-20.12.0.tar.xz";
     };
   };
   juk = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/juk-20.08.3.tar.xz";
-      sha256 = "1jvj0r4grm55cnck4apnh4fh44mv1ycm0pprrkh57iwj1dlf7kif";
-      name = "juk-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/juk-20.12.0.tar.xz";
+      sha256 = "a6f9f58f6a354de083ff6274ceaad2025f2876b70c45e8451cb90dd4848e908a";
+      name = "juk-20.12.0.tar.xz";
     };
   };
   k3b = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/k3b-20.08.3.tar.xz";
-      sha256 = "0qg2p6gdg0clgv6qab5vr0i451m9hqqmpwq335w8m9nwb6wg30cx";
-      name = "k3b-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/k3b-20.12.0.tar.xz";
+      sha256 = "24cf0b91f4731ed04d90fb2efce3985231833dc3cd0ddc24b83eace3e060a0c7";
+      name = "k3b-20.12.0.tar.xz";
     };
   };
   kaccounts-integration = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kaccounts-integration-20.08.3.tar.xz";
-      sha256 = "006cglw5ai274a1r5jbk109mdrvw8v6fp3cdyi1kbrq7lp3123a2";
-      name = "kaccounts-integration-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kaccounts-integration-20.12.0.tar.xz";
+      sha256 = "5bc0d40fd52a01bf6d80f7d2db54414dc5bcbf693d1c01e8546e1adaf9137f8d";
+      name = "kaccounts-integration-20.12.0.tar.xz";
     };
   };
   kaccounts-providers = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kaccounts-providers-20.08.3.tar.xz";
-      sha256 = "1vpv366bzj0sk7dqyxrq06a8ixgaaqi125mf2gmybvhj5yvrn3fp";
-      name = "kaccounts-providers-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kaccounts-providers-20.12.0.tar.xz";
+      sha256 = "77f4394b47e9787f6683dec5519d2118997baa32abcc1a09fbe4b2602d003bdd";
+      name = "kaccounts-providers-20.12.0.tar.xz";
     };
   };
   kaddressbook = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kaddressbook-20.08.3.tar.xz";
-      sha256 = "00mia1jh2c5rcnsyx3wizjdg65pvpazfb8ayppjzv4rrc2nhr9nn";
-      name = "kaddressbook-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kaddressbook-20.12.0.tar.xz";
+      sha256 = "6ceff2002af65c6edc0cfa98ac4b29c6fc451e48c15c853f6e65c356408dc7db";
+      name = "kaddressbook-20.12.0.tar.xz";
     };
   };
   kajongg = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kajongg-20.08.3.tar.xz";
-      sha256 = "0wr045xqm1q03vy0jbgrldpdc9k3lgnhd39yhi574la367ayffpa";
-      name = "kajongg-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kajongg-20.12.0.tar.xz";
+      sha256 = "b9d4634cb6fe7e7fa12be3f3254cc02fe98912083034be3b7bfbf47fba5dcd0d";
+      name = "kajongg-20.12.0.tar.xz";
     };
   };
   kalarm = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kalarm-20.08.3.tar.xz";
-      sha256 = "0194rapyvnpmhkba0rgclrai1ywx9anr8dski0j6z1yg0kgav8df";
-      name = "kalarm-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kalarm-20.12.0.tar.xz";
+      sha256 = "081b6d6e039406e064be0f37d75a8dfc7b7126909c181169716a160d63b1e9f6";
+      name = "kalarm-20.12.0.tar.xz";
     };
   };
   kalarmcal = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kalarmcal-20.08.3.tar.xz";
-      sha256 = "1i9hi3y4j2pmdmlj13kl13vfplxrh8w23fxz0mmawi1wn533fp66";
-      name = "kalarmcal-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kalarmcal-20.12.0.tar.xz";
+      sha256 = "7a6c76edfafbfc10b3f392ce05eca4921904df321c395dbc9a5b036439c924d6";
+      name = "kalarmcal-20.12.0.tar.xz";
     };
   };
   kalgebra = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kalgebra-20.08.3.tar.xz";
-      sha256 = "0k7miil5ilrw68j6xl9g6cf3zfw7g52h0gfwd5j248nx2nxr150c";
-      name = "kalgebra-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kalgebra-20.12.0.tar.xz";
+      sha256 = "7e638940d7d3dbbe98c6631aa1a7576af50f379ffff229e46d7cd32d599c8be2";
+      name = "kalgebra-20.12.0.tar.xz";
     };
   };
   kalzium = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kalzium-20.08.3.tar.xz";
-      sha256 = "1r80bnpdrybsdwcblpj7cg32dv90l79gs0i42gpm6inilfr3vp5n";
-      name = "kalzium-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kalzium-20.12.0.tar.xz";
+      sha256 = "aed26e1dde8393fc9bb1db15a4b9b611a472f27cce2b6cbf362466eded51ba8e";
+      name = "kalzium-20.12.0.tar.xz";
     };
   };
   kamera = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kamera-20.08.3.tar.xz";
-      sha256 = "06fwxdgbyywdrf1r0w17w3chfr0s8jhqswz9chmdfds9f2bb45cr";
-      name = "kamera-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kamera-20.12.0.tar.xz";
+      sha256 = "70f3d7ca9a8db91c45622492fa5976ba28fea07023ad8ac619cc2ab8665c2d5f";
+      name = "kamera-20.12.0.tar.xz";
     };
   };
   kamoso = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kamoso-20.08.3.tar.xz";
-      sha256 = "0zhl3va65ajz3hdggg0jvvgvj14s461pjw9adw9bnfcbs4jzkl2y";
-      name = "kamoso-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kamoso-20.12.0.tar.xz";
+      sha256 = "09a9d617f8521ac107545940e8d50dc393d76027a40fac18b4cecc7d54fa8114";
+      name = "kamoso-20.12.0.tar.xz";
     };
   };
   kanagram = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kanagram-20.08.3.tar.xz";
-      sha256 = "1cyx8yq03xaw34ic69ghz9gafk8l30qinp0kkp9a1wh4pry8rnxf";
-      name = "kanagram-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kanagram-20.12.0.tar.xz";
+      sha256 = "0f3fa7c52537f9c31744816fb1ec44967b9fb35b270a20ebec88e51bed9e3504";
+      name = "kanagram-20.12.0.tar.xz";
     };
   };
   kapman = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kapman-20.08.3.tar.xz";
-      sha256 = "0nh1f0v026rib5ahj1mhvs99yabrgdq71bis465vfpm4favnirzy";
-      name = "kapman-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kapman-20.12.0.tar.xz";
+      sha256 = "7086781ac11be14fd5f3e96aa0bb3f0c6681954e5999e6f8ff6f6412a9d9a393";
+      name = "kapman-20.12.0.tar.xz";
     };
   };
   kapptemplate = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kapptemplate-20.08.3.tar.xz";
-      sha256 = "1r98ym9sazjzknxfw58hjiyxhmi49fyhrdn02v0b8fm711vprxab";
-      name = "kapptemplate-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kapptemplate-20.12.0.tar.xz";
+      sha256 = "1c88a5c1d4122e3e4635fc3649042cdcde8d08ac007832a72c302559c45d28ad";
+      name = "kapptemplate-20.12.0.tar.xz";
     };
   };
   kate = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kate-20.08.3.tar.xz";
-      sha256 = "1m7ximinknc0l9zqv4p25ybn6zysz59l4vvdb9xkhjp53aqskdz9";
-      name = "kate-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kate-20.12.0.tar.xz";
+      sha256 = "69017d7369bbcac7a3e350fc0e02cbcfbf5ce09e89149e765a1cd647f3cb3c0f";
+      name = "kate-20.12.0.tar.xz";
     };
   };
   katomic = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/katomic-20.08.3.tar.xz";
-      sha256 = "1v31x6371r9ccvc676vq5dlpkp4829xf0r37dnvdxlfm22mgsdnk";
-      name = "katomic-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/katomic-20.12.0.tar.xz";
+      sha256 = "00bca558a18de42ff896376c1c2665dde19e7e041d18e6ed13ac16c3754189b6";
+      name = "katomic-20.12.0.tar.xz";
     };
   };
   kbackup = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kbackup-20.08.3.tar.xz";
-      sha256 = "1sayzvj46ckhn5zgp7qi6zmrmd7bjh5mg05mcl5pfwv4dcvxkrng";
-      name = "kbackup-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kbackup-20.12.0.tar.xz";
+      sha256 = "612302a289d5ecfa0045935dbe7e349ee0f3bab79ef4720f5390a846736cd35d";
+      name = "kbackup-20.12.0.tar.xz";
     };
   };
   kblackbox = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kblackbox-20.08.3.tar.xz";
-      sha256 = "0vka2pswbza1z8f97nhxcjrczx4w1x0qyjpzs9ycn9a14smqpsrh";
-      name = "kblackbox-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kblackbox-20.12.0.tar.xz";
+      sha256 = "10ac9688b5857f7d672c33357b203d4854cb1fe2175cc7c713873eb008e14551";
+      name = "kblackbox-20.12.0.tar.xz";
     };
   };
   kblocks = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kblocks-20.08.3.tar.xz";
-      sha256 = "1jc063xn6dphydf49kv0izzy0nv06dr412xxjvkp7vccwv9qd5gf";
-      name = "kblocks-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kblocks-20.12.0.tar.xz";
+      sha256 = "62c858bfd3445d712a58b681884ceebbd368b08daeb0cd4812b7aaf56baace27";
+      name = "kblocks-20.12.0.tar.xz";
     };
   };
   kbounce = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kbounce-20.08.3.tar.xz";
-      sha256 = "0863vlirljvf101mdv6jxprj9axs4cikrnld3wvxrcqw3w2dy6wy";
-      name = "kbounce-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kbounce-20.12.0.tar.xz";
+      sha256 = "666d2374fcf99c3a4964d6b604a4ea04a3537b50ba0ddd473176708ac307be7a";
+      name = "kbounce-20.12.0.tar.xz";
     };
   };
   kbreakout = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kbreakout-20.08.3.tar.xz";
-      sha256 = "14nd1dnbdyxv59y8iildhydhxgal38hvj7bk6544glwl8yalak8z";
-      name = "kbreakout-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kbreakout-20.12.0.tar.xz";
+      sha256 = "440e55b7656532ab46bbfb538d5e8e89f25cbfbdae70c38ac178780b3a13124f";
+      name = "kbreakout-20.12.0.tar.xz";
     };
   };
   kbruch = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kbruch-20.08.3.tar.xz";
-      sha256 = "03s1hl4h8rsx0gn7wqfssi1ga4igx48jb47gpw6f9rfjm8f199vb";
-      name = "kbruch-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kbruch-20.12.0.tar.xz";
+      sha256 = "b74531af478cd0dd3340f9063e410e046123359aec3d6e54b431756e9f187f52";
+      name = "kbruch-20.12.0.tar.xz";
     };
   };
   kcachegrind = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcachegrind-20.08.3.tar.xz";
-      sha256 = "17j06z9cpj5qhfbp1xgw4qmhi4jckf2i99c9brys4ifb3p0rkbrs";
-      name = "kcachegrind-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcachegrind-20.12.0.tar.xz";
+      sha256 = "e9543784589d7de2de8bfcd0e398f708f54543a208115ab492843cd996a06ac4";
+      name = "kcachegrind-20.12.0.tar.xz";
     };
   };
   kcalc = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcalc-20.08.3.tar.xz";
-      sha256 = "1mk30fkv51w3fqlpkzgm1yj5sp98h26kkphplqkjva5v6s1jzmjy";
-      name = "kcalc-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcalc-20.12.0.tar.xz";
+      sha256 = "3c92a39a349225cbe6fa1eeb84ea5a937172d6a216e06e9f63b954118390482b";
+      name = "kcalc-20.12.0.tar.xz";
     };
   };
   kcalutils = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcalutils-20.08.3.tar.xz";
-      sha256 = "1i2yh4gvdwlylj7f7p32g1z7lzh3p19rrbd96l1gqhy700f2whpw";
-      name = "kcalutils-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcalutils-20.12.0.tar.xz";
+      sha256 = "c89cc5278e2701ac25445b0cb637468b26a3d54da1f81d67b9b49920017f70bf";
+      name = "kcalutils-20.12.0.tar.xz";
     };
   };
   kcharselect = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcharselect-20.08.3.tar.xz";
-      sha256 = "1p6rijjfa2jk4vr0ivjn6p5qf2ys5kvhw0cwfyjs45ff7zg0s2ga";
-      name = "kcharselect-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcharselect-20.12.0.tar.xz";
+      sha256 = "3e96bdff6a60b0ca0bb8496c7a2d8d1fec19a3233956ddd6bcb4bb21a2a3d37b";
+      name = "kcharselect-20.12.0.tar.xz";
     };
   };
   kcolorchooser = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcolorchooser-20.08.3.tar.xz";
-      sha256 = "1874qa04whiivyydxfcn0f1xch515ga1af4ym42zqz64j3kq7i47";
-      name = "kcolorchooser-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcolorchooser-20.12.0.tar.xz";
+      sha256 = "dedcf2020b98c7edc7945d01ae6b38ac62d27c2e6b4e898c98a2f620fffca7ba";
+      name = "kcolorchooser-20.12.0.tar.xz";
     };
   };
   kcron = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kcron-20.08.3.tar.xz";
-      sha256 = "1piwssyg9fvah25gql6w0n8xf634f6gy475cz52gb1bl7rp72q6j";
-      name = "kcron-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kcron-20.12.0.tar.xz";
+      sha256 = "12a688f158d174b94f6ab67fb9e72b86ff5d8d34100f4093e26a837cf7894c87";
+      name = "kcron-20.12.0.tar.xz";
     };
   };
   kdebugsettings = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdebugsettings-20.08.3.tar.xz";
-      sha256 = "11xnvr9qib3hnp48whsw659c724s2114p5dr3fswvhm3hkw1aky7";
-      name = "kdebugsettings-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdebugsettings-20.12.0.tar.xz";
+      sha256 = "dc62647957f68a6579f43474d96a2efed1cd5a3249f5f6bd87a72deef02d3561";
+      name = "kdebugsettings-20.12.0.tar.xz";
     };
   };
   kdeconnect-kde = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdeconnect-kde-20.08.3.tar.xz";
-      sha256 = "0x10ga81qlsahavmv356xzjxyds41y2b4v338rqcyqkxvfmxj01k";
-      name = "kdeconnect-kde-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdeconnect-kde-20.12.0.tar.xz";
+      sha256 = "92339009b2b41337827a6fa22b500a46ca192e6fa4cd493af13f9b9f9ad58d20";
+      name = "kdeconnect-kde-20.12.0.tar.xz";
     };
   };
   kde-dev-scripts = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kde-dev-scripts-20.08.3.tar.xz";
-      sha256 = "0x8ba4mlxx17vk674738xln2dy696b148fa3s87za4yb4jj9gc5n";
-      name = "kde-dev-scripts-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kde-dev-scripts-20.12.0.tar.xz";
+      sha256 = "b38233ff8ab8ddf19c433ae298545a44595d8f710a8b277d4a3b6ebafbdadf88";
+      name = "kde-dev-scripts-20.12.0.tar.xz";
     };
   };
   kde-dev-utils = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kde-dev-utils-20.08.3.tar.xz";
-      sha256 = "0k7zb1km89nnqfi2p1mhp6dvwkhmgbcgw89301acag34yy954dvn";
-      name = "kde-dev-utils-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kde-dev-utils-20.12.0.tar.xz";
+      sha256 = "5390c9e2f9f416faf2f0c80741db1768bed6a4b1625bcd12bdbdb767165f42c7";
+      name = "kde-dev-utils-20.12.0.tar.xz";
     };
   };
   kdeedu-data = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdeedu-data-20.08.3.tar.xz";
-      sha256 = "1k164h4n8r4yjlll5900fz764lr0qiy3q1fpcpkr8f1n7qs7f797";
-      name = "kdeedu-data-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdeedu-data-20.12.0.tar.xz";
+      sha256 = "bb96df997b6126204c049771a4980f9f06d37af243fdac7c84567697ba779122";
+      name = "kdeedu-data-20.12.0.tar.xz";
     };
   };
   kdegraphics-mobipocket = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdegraphics-mobipocket-20.08.3.tar.xz";
-      sha256 = "0ifxbwn7pmxr7y4ri617a303b27nqwqa418isgfrfk11jc4yyxhq";
-      name = "kdegraphics-mobipocket-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdegraphics-mobipocket-20.12.0.tar.xz";
+      sha256 = "6572bd16eb1af1a1fe458ea898e8391a74a37997047a39f3fbc0bc742940a83a";
+      name = "kdegraphics-mobipocket-20.12.0.tar.xz";
     };
   };
   kdegraphics-thumbnailers = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdegraphics-thumbnailers-20.08.3.tar.xz";
-      sha256 = "0mbzkw7pxcfmkpb8ivhahnxkkrkjhmbjqy2l9gqx35gp5855gmxf";
-      name = "kdegraphics-thumbnailers-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdegraphics-thumbnailers-20.12.0.tar.xz";
+      sha256 = "790dd2d4d27ca5677007182384582cc265759a3fe660ef477bda4e9f9b158fd1";
+      name = "kdegraphics-thumbnailers-20.12.0.tar.xz";
     };
   };
   kdenetwork-filesharing = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdenetwork-filesharing-20.08.3.tar.xz";
-      sha256 = "0id19wmiivdrx10r1hwbwi7bx6g1v9g5lpbhlmfrapvy82ijfmbg";
-      name = "kdenetwork-filesharing-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdenetwork-filesharing-20.12.0.tar.xz";
+      sha256 = "cc0f8554e3b0ed2654d7bcfddad1fd8b5714b1852458b66775b7bcf7e9df565d";
+      name = "kdenetwork-filesharing-20.12.0.tar.xz";
     };
   };
   kdenlive = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdenlive-20.08.3.tar.xz";
-      sha256 = "187d5khqq9ckmqp8amd7ghlvig1z97w2jzm9s4zsfhjzyqv3d3wz";
-      name = "kdenlive-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdenlive-20.12.0.tar.xz";
+      sha256 = "c2be4227edc29e9d835dbe21ee3ca2986a44cd494dffc8b353a526510fb40d74";
+      name = "kdenlive-20.12.0.tar.xz";
     };
   };
   kdepim-addons = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdepim-addons-20.08.3.tar.xz";
-      sha256 = "17m8pwiig46pc6x4ylvymb3b6c7xcm2df3vjma665kcir1dr0q7p";
-      name = "kdepim-addons-20.08.3.tar.xz";
-    };
-  };
-  kdepim-apps-libs = {
-    version = "20.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdepim-apps-libs-20.08.3.tar.xz";
-      sha256 = "08iw1p9mv4jic7pk6skxc5anp7k46lhcdqxpq1i6wlhbrk6bpsvg";
-      name = "kdepim-apps-libs-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdepim-addons-20.12.0.tar.xz";
+      sha256 = "c6dded77181d32b3eb5f8940eadd3e39bfa75c8d0981104acd9b3364c62e4e3d";
+      name = "kdepim-addons-20.12.0.tar.xz";
     };
   };
   kdepim-runtime = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdepim-runtime-20.08.3.tar.xz";
-      sha256 = "0zz2zwq3gr177vgkwz6b70q4n2ra4ym58f167pgvi9kxv3884fib";
-      name = "kdepim-runtime-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdepim-runtime-20.12.0.tar.xz";
+      sha256 = "6dd4cd1328aeb2699a51abf41056b7bb009104803a3f2cf70fc4966b21344b01";
+      name = "kdepim-runtime-20.12.0.tar.xz";
     };
   };
   kdesdk-kioslaves = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdesdk-kioslaves-20.08.3.tar.xz";
-      sha256 = "1kwzms0qha058cm92d4f8pr89r3bqaqx5zfw6gz05s6lg892j5in";
-      name = "kdesdk-kioslaves-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdesdk-kioslaves-20.12.0.tar.xz";
+      sha256 = "59d02f5b11685f7e4cc4c4a5209c96df84b5b78c04ce94e970b07f0ce766aebf";
+      name = "kdesdk-kioslaves-20.12.0.tar.xz";
     };
   };
   kdesdk-thumbnailers = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdesdk-thumbnailers-20.08.3.tar.xz";
-      sha256 = "10fc0agpvzpqdxqynd70vzya0g1nbdw0ylbnl9w35n9jhww42jff";
-      name = "kdesdk-thumbnailers-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdesdk-thumbnailers-20.12.0.tar.xz";
+      sha256 = "7b10b5edd45d86ecf5392e14e449fc453798dadc3196fb91ef6078a1e55ef7b8";
+      name = "kdesdk-thumbnailers-20.12.0.tar.xz";
     };
   };
   kdf = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdf-20.08.3.tar.xz";
-      sha256 = "02k5nhsf1zzkx9cl3r2500pj2zfmvjhlfsb3smgpka6in7iivxyp";
-      name = "kdf-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdf-20.12.0.tar.xz";
+      sha256 = "e995da41f20c3be0f4ee81574d2b84677d4024fd41adc345f67efe70d365eb84";
+      name = "kdf-20.12.0.tar.xz";
     };
   };
   kdialog = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdialog-20.08.3.tar.xz";
-      sha256 = "0knl6176bjazjiacg1qqaldlqcjlb3bi829sliq1sdh4lzzwrbzk";
-      name = "kdialog-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdialog-20.12.0.tar.xz";
+      sha256 = "2479ea4a4568314abbefff4d4edb84b2ac437f59805908044d001792efc46a1d";
+      name = "kdialog-20.12.0.tar.xz";
     };
   };
   kdiamond = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kdiamond-20.08.3.tar.xz";
-      sha256 = "0ls1kg3wank1al46knq12jilmp8gaa4rn7zbgflcrhgy5gw8l5px";
-      name = "kdiamond-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kdiamond-20.12.0.tar.xz";
+      sha256 = "f1531c598595c2765d7ba6faccd82cba6d1de2e651033851515a094146cfddc7";
+      name = "kdiamond-20.12.0.tar.xz";
     };
   };
   keditbookmarks = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/keditbookmarks-20.08.3.tar.xz";
-      sha256 = "0m8ap5hvjgldj9hdk6shpkv8xylhhjla2xn1zs86pvj4la3zh4f8";
-      name = "keditbookmarks-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/keditbookmarks-20.12.0.tar.xz";
+      sha256 = "a17cc82f3698470eade7ed2e9437b2bd4c6b0ede211a5829d130d4e6efe21d90";
+      name = "keditbookmarks-20.12.0.tar.xz";
     };
   };
   kfind = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kfind-20.08.3.tar.xz";
-      sha256 = "10i5mw6q2parq5w7pi955kgfvdlw8hwis2p7r9vkvabjdk69nkdr";
-      name = "kfind-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kfind-20.12.0.tar.xz";
+      sha256 = "006e6a842b85f4c3387b4333e2eba869d0ae13e0516b069325963630a74b768d";
+      name = "kfind-20.12.0.tar.xz";
     };
   };
   kfloppy = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kfloppy-20.08.3.tar.xz";
-      sha256 = "1cp0pwgldscc7va508gk43im3fv0lsxd5sbhpw8kxlzjlpbwlp8v";
-      name = "kfloppy-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kfloppy-20.12.0.tar.xz";
+      sha256 = "8b8edbef665820f6b7d270f5034c4ddf04b5b8aabfffdda49d626610a929351a";
+      name = "kfloppy-20.12.0.tar.xz";
     };
   };
   kfourinline = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kfourinline-20.08.3.tar.xz";
-      sha256 = "0h1n44dncr2siw447n7b0gkx3380vajvqjsgjvapkg7m7bmz7nsv";
-      name = "kfourinline-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kfourinline-20.12.0.tar.xz";
+      sha256 = "aba4d1c17b732217ea5e060c898afd26caa16b0d87fab575c288b932361d9d5e";
+      name = "kfourinline-20.12.0.tar.xz";
     };
   };
   kgeography = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kgeography-20.08.3.tar.xz";
-      sha256 = "1mk5cip55chc8pmh8wfl7an5x076ywisr0i7isqcjaij2cv54283";
-      name = "kgeography-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kgeography-20.12.0.tar.xz";
+      sha256 = "ace0252aa0c6c2b925d72b3aa781e467d6bd25a0a1d14b994ea169b6cbe6835e";
+      name = "kgeography-20.12.0.tar.xz";
     };
   };
   kget = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kget-20.08.3.tar.xz";
-      sha256 = "144ydk8bbfirph464mkkvwpnynj465i2ynhm8n9d330kcrhnaxd0";
-      name = "kget-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kget-20.12.0.tar.xz";
+      sha256 = "c67b7968f2d9bbc3528042b5fc899066783789e4d98ba4b6fe51d4030564ec59";
+      name = "kget-20.12.0.tar.xz";
     };
   };
   kgoldrunner = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kgoldrunner-20.08.3.tar.xz";
-      sha256 = "101cdl04wb6xbq95b51ax36570y9ahkcy5gccqsyvc307ij9yg7r";
-      name = "kgoldrunner-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kgoldrunner-20.12.0.tar.xz";
+      sha256 = "d1bdce536ba4eb6aa4e76ddf59fa5f1b7e787b69fc9d206d145eaa94472b2a9f";
+      name = "kgoldrunner-20.12.0.tar.xz";
     };
   };
   kgpg = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kgpg-20.08.3.tar.xz";
-      sha256 = "1ip21yal37yxg5i5sfy6lgfb3sz9lld0dwa7a1w4lbddf9w3akd6";
-      name = "kgpg-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kgpg-20.12.0.tar.xz";
+      sha256 = "8c21ad78039c7f8d7bcc5d3c25587533705e94c4c07552b36dc4e3340bfda66d";
+      name = "kgpg-20.12.0.tar.xz";
     };
   };
   khangman = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/khangman-20.08.3.tar.xz";
-      sha256 = "1zwdd2gpjkld3vkawp0lj83il257ryxf8wpmbgzn1wz8sxxi01jj";
-      name = "khangman-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/khangman-20.12.0.tar.xz";
+      sha256 = "43424a87b624c4dca603095c7b35ad463e4e35f9946157c660b8d6939a91ef8e";
+      name = "khangman-20.12.0.tar.xz";
     };
   };
   khelpcenter = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/khelpcenter-20.08.3.tar.xz";
-      sha256 = "1xan4awwgs08k7ksfy80rfcxqd6bi8i1fjdgy55hh7wshv76zf5r";
-      name = "khelpcenter-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/khelpcenter-20.12.0.tar.xz";
+      sha256 = "8544416929518a3744b933c88a13f4f878fd6fab915866069557862f663c855a";
+      name = "khelpcenter-20.12.0.tar.xz";
     };
   };
   kidentitymanagement = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kidentitymanagement-20.08.3.tar.xz";
-      sha256 = "0vkydvf4yw3qlqrg9m1zdm6j0c1crxdvc7l24yls9fjbj957vbls";
-      name = "kidentitymanagement-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kidentitymanagement-20.12.0.tar.xz";
+      sha256 = "1063a222119a7ac5197f3adb7367eb7a5ce562da7303b899c6f964d59f103d91";
+      name = "kidentitymanagement-20.12.0.tar.xz";
     };
   };
   kig = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kig-20.08.3.tar.xz";
-      sha256 = "1dvizdfkvl7p7hr4xm4zh51lpr8qr3s5j5zz162s7arr7sws4w8h";
-      name = "kig-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kig-20.12.0.tar.xz";
+      sha256 = "16f09ee6fde0865ad2fb87528eae8d8ec4ab7e69a35ab43ec25fa91f0e200626";
+      name = "kig-20.12.0.tar.xz";
     };
   };
   kigo = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kigo-20.08.3.tar.xz";
-      sha256 = "0sx3klivzn8h96mpnbkiv2nbi2l6w0j6fclj7q3ql3cm81jh6n15";
-      name = "kigo-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kigo-20.12.0.tar.xz";
+      sha256 = "e9bbc622ad41e542890008d4a75ce1fae8d249a310dd23dabd56bbfabd280721";
+      name = "kigo-20.12.0.tar.xz";
     };
   };
   killbots = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/killbots-20.08.3.tar.xz";
-      sha256 = "1j41my0brpqpvd8xibv39z4x4kmw1sqz7wy7ibhh0zir3jh64n83";
-      name = "killbots-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/killbots-20.12.0.tar.xz";
+      sha256 = "1e21b561db12110b762edb4196feb960307fb1bc5854e34f54965b41387f2689";
+      name = "killbots-20.12.0.tar.xz";
     };
   };
   kimagemapeditor = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kimagemapeditor-20.08.3.tar.xz";
-      sha256 = "1m9mrksdl08ijmpmx3lhdysnm70mrnqz9rlbcn1h95p2sq0bk8cg";
-      name = "kimagemapeditor-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kimagemapeditor-20.12.0.tar.xz";
+      sha256 = "51a547986491141ace0c5537473e677ddf90921419a55d1b5fe4dfa906692910";
+      name = "kimagemapeditor-20.12.0.tar.xz";
     };
   };
   kimap = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kimap-20.08.3.tar.xz";
-      sha256 = "16paglkqgnyzwjydhn02qw7zg0d4casir4bsfch15wdmqv389mrg";
-      name = "kimap-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kimap-20.12.0.tar.xz";
+      sha256 = "d2f355e11f61bc25dc448b2943824940e34f918803b5af0e0079d7a914575354";
+      name = "kimap-20.12.0.tar.xz";
     };
   };
   kio-extras = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kio-extras-20.08.3.tar.xz";
-      sha256 = "0i7k9asc97r9z4lfk5hyf7mcbx0za7j6v4dhqn43j5v4x2i0201c";
-      name = "kio-extras-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kio-extras-20.12.0.tar.xz";
+      sha256 = "530a9643009647d6b8e8e799b4018ce5d06a687c918f53af6652dbfa7fe3ab29";
+      name = "kio-extras-20.12.0.tar.xz";
     };
   };
   kio-gdrive = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kio-gdrive-20.08.3.tar.xz";
-      sha256 = "0pp0nvsnfdm8vskw194qjfac4agnlsjm44w1704b5sqx6i27dafy";
-      name = "kio-gdrive-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kio-gdrive-20.12.0.tar.xz";
+      sha256 = "332e60ae9df25cc40b31e7afabc0dc0cadc4129a9204832e5d93cdab4746e52e";
+      name = "kio-gdrive-20.12.0.tar.xz";
     };
   };
   kipi-plugins = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kipi-plugins-20.08.3.tar.xz";
-      sha256 = "1pplhv8yjfl1ifx9ykf4w2lgma8jvshihmd5c5mz9liqk3lawq15";
-      name = "kipi-plugins-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kipi-plugins-20.12.0.tar.xz";
+      sha256 = "54bac3f5beffd4034cbc12ca8c7fbf6816f921be1db39e64a081b9c4f271878e";
+      name = "kipi-plugins-20.12.0.tar.xz";
     };
   };
   kirigami-gallery = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kirigami-gallery-20.08.3.tar.xz";
-      sha256 = "0l100ng8ai55s0vl8nkpq4vysy2nc6sk1dbisc2mp7br74ykyfp9";
-      name = "kirigami-gallery-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kirigami-gallery-20.12.0.tar.xz";
+      sha256 = "df6b363765e6671e0abc3f19c0abe3b2ef1f0e3a563964ab9acc3c7fa9629b32";
+      name = "kirigami-gallery-20.12.0.tar.xz";
     };
   };
   kiriki = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kiriki-20.08.3.tar.xz";
-      sha256 = "1gddjii84cbz1dg8k0pnd3dyzar4lvj03j9v84vabggjjjbpir0f";
-      name = "kiriki-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kiriki-20.12.0.tar.xz";
+      sha256 = "9d4cffaa7fd5f8f3802b11ef1eb48fbe1dd26e55c0d4dd78f644e6401d623456";
+      name = "kiriki-20.12.0.tar.xz";
     };
   };
   kiten = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kiten-20.08.3.tar.xz";
-      sha256 = "0n9mq86gcl6s2f45l8lbp4gsdj356l78xjkdvm14f6qlh81vsqlc";
-      name = "kiten-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kiten-20.12.0.tar.xz";
+      sha256 = "207131e7e4b3a57d6f452fdd478e91257582cd7d9056abb584c46ceea0dd43d2";
+      name = "kiten-20.12.0.tar.xz";
     };
   };
   kitinerary = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kitinerary-20.08.3.tar.xz";
-      sha256 = "169pmy5fyjkbya8r2kdkd9s83sim0jplc3lx8bv2xh6r10mvzgm6";
-      name = "kitinerary-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kitinerary-20.12.0.tar.xz";
+      sha256 = "74a11aacd790f86a5b99de152cfcd329b0c2a7697ae6f3c6f3e80fd250f87393";
+      name = "kitinerary-20.12.0.tar.xz";
     };
   };
   kjumpingcube = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kjumpingcube-20.08.3.tar.xz";
-      sha256 = "19246jwwd686x8i0jrvz2c8mpkf6qhm7rnskzin59dqzr76xrpgz";
-      name = "kjumpingcube-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kjumpingcube-20.12.0.tar.xz";
+      sha256 = "f8aa68d71256f8aabc49fcc0c142502fd7ed352ce6ba516ff9254049681c67d6";
+      name = "kjumpingcube-20.12.0.tar.xz";
     };
   };
   kldap = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kldap-20.08.3.tar.xz";
-      sha256 = "1ihaazsnb9r30m2qhzcp2ns9f5fs7l3agsc9f9wxi4cyw73bq0n3";
-      name = "kldap-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kldap-20.12.0.tar.xz";
+      sha256 = "938c6dfd79fcfb02aac1b08467bceab99994f861197fef82694dfa6eb3b44b02";
+      name = "kldap-20.12.0.tar.xz";
     };
   };
   kleopatra = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kleopatra-20.08.3.tar.xz";
-      sha256 = "1r879g7hw3c5cww58z0kvqj47pgzbiq1vpgxz847smrylqajcpyi";
-      name = "kleopatra-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kleopatra-20.12.0.tar.xz";
+      sha256 = "d99543b615b03381aa266677e81d690e57b2009d84e1a0b03f9a1ba697ce7bfc";
+      name = "kleopatra-20.12.0.tar.xz";
     };
   };
   klettres = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/klettres-20.08.3.tar.xz";
-      sha256 = "0irc0f7vjznlsczan30zzprbnvgnbg19vabr97cw9rkkfa28azx9";
-      name = "klettres-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/klettres-20.12.0.tar.xz";
+      sha256 = "cdb85764f5f28c9f03abad20329206d5bf5a5c1481a8b9f550ef5502160f5ffa";
+      name = "klettres-20.12.0.tar.xz";
     };
   };
   klickety = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/klickety-20.08.3.tar.xz";
-      sha256 = "1qsm9grmy0bnalpdghg48xi68zzk6ysmg6n0d74ldmmnirv3r0zf";
-      name = "klickety-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/klickety-20.12.0.tar.xz";
+      sha256 = "310baa29e713a53478c8d19c9cab97303f17320e7c01c177e5109563f23ac287";
+      name = "klickety-20.12.0.tar.xz";
     };
   };
   klines = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/klines-20.08.3.tar.xz";
-      sha256 = "1l95ph1sjp3r1q065k3rj18lm36krl7bh41zgqh021p692ywc48c";
-      name = "klines-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/klines-20.12.0.tar.xz";
+      sha256 = "306ed70f9cb789455223bb9d9de74020df2f2622af917d6c8f84cecc15b71479";
+      name = "klines-20.12.0.tar.xz";
     };
   };
   kmag = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmag-20.08.3.tar.xz";
-      sha256 = "0y44gz3qn91vl840xz25l5kc5jj82k5qqxkgsvvyld2s99rif84k";
-      name = "kmag-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmag-20.12.0.tar.xz";
+      sha256 = "0ade18c35210cd80827ba239a413343663f04efe9974efdf6fe2aa50a3549975";
+      name = "kmag-20.12.0.tar.xz";
     };
   };
   kmahjongg = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmahjongg-20.08.3.tar.xz";
-      sha256 = "0wgp9m7xzf5ysmrrnyng4p4jypvzfnqkyw62gknl0qhk531cgq3h";
-      name = "kmahjongg-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmahjongg-20.12.0.tar.xz";
+      sha256 = "8d73117b087476967775c6d8f8fd39901e06bc199c80cbceed6afd2f962492b9";
+      name = "kmahjongg-20.12.0.tar.xz";
     };
   };
   kmail = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmail-20.08.3.tar.xz";
-      sha256 = "0g59s7wl0n4bp8kw559rdlamlqxl47qvwfms9kr9ign35rvs0ghg";
-      name = "kmail-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmail-20.12.0.tar.xz";
+      sha256 = "89ded51ac8d33c62a15ba592b2beca13d05670541cc1515567ad30e4a6d7a5f2";
+      name = "kmail-20.12.0.tar.xz";
     };
   };
   kmail-account-wizard = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmail-account-wizard-20.08.3.tar.xz";
-      sha256 = "0vama5a02dfgxrl4iz88lbi8dvq3d9b055xil770d90pwp0sljcz";
-      name = "kmail-account-wizard-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmail-account-wizard-20.12.0.tar.xz";
+      sha256 = "b14cbd75209c9e294e781ab6051f3519df1ae8559a78da409c8697a0bdee8aa3";
+      name = "kmail-account-wizard-20.12.0.tar.xz";
     };
   };
   kmailtransport = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmailtransport-20.08.3.tar.xz";
-      sha256 = "07552qj3ngwvyss7f8cy87c0gmzc47agn54wk85qq0v1fwr73n6z";
-      name = "kmailtransport-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmailtransport-20.12.0.tar.xz";
+      sha256 = "3ead5834ecb409f04114b30656ac8849f118929dd88cd5b120338e1c50b0bc1c";
+      name = "kmailtransport-20.12.0.tar.xz";
     };
   };
   kmbox = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmbox-20.08.3.tar.xz";
-      sha256 = "0ipmwcicn3qklybqy9v41lh7byn7j62ja8b0xf06z9nliwkk4b0b";
-      name = "kmbox-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmbox-20.12.0.tar.xz";
+      sha256 = "c7f32faa9b9a6424c2fa063c9b0b84c3a250a7fcd37a056e3f3997428fd28ed3";
+      name = "kmbox-20.12.0.tar.xz";
     };
   };
   kmime = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmime-20.08.3.tar.xz";
-      sha256 = "1ndbx712vm4v0fi7p8j28d8z35h3bmsixc97z5r9dg03v1kzd36v";
-      name = "kmime-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmime-20.12.0.tar.xz";
+      sha256 = "03375fd4963ad87c675b091c82e4d4ecfd5b17ed513964f7567a38e6b33caf64";
+      name = "kmime-20.12.0.tar.xz";
     };
   };
   kmines = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmines-20.08.3.tar.xz";
-      sha256 = "1mn5hip3vnzmkk1hy14glsplp7f5pm56yv0d5mz25icfgw0xa6lp";
-      name = "kmines-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmines-20.12.0.tar.xz";
+      sha256 = "e59c16919880ce081cfab2f0a655e41a61db85f5ee18b827c7d70a2c07e41243";
+      name = "kmines-20.12.0.tar.xz";
     };
   };
   kmix = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmix-20.08.3.tar.xz";
-      sha256 = "00gm93faqmqx0hhkxi3k2pn6sq82k2f622vqgk7mwznkpg66mf4k";
-      name = "kmix-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmix-20.12.0.tar.xz";
+      sha256 = "161b743868a4fe3dad42c5a50a9568c61d8e44cf73f1f4f3e53e2de1c8936e72";
+      name = "kmix-20.12.0.tar.xz";
     };
   };
   kmousetool = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmousetool-20.08.3.tar.xz";
-      sha256 = "09qznykysr42rzz5cmqvhvz91cr8dbzwjd73hwaib2lfs3c2cgbl";
-      name = "kmousetool-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmousetool-20.12.0.tar.xz";
+      sha256 = "768281644d77d9cbc0e88165b411f77ec86400fe3e0961aaba4f0b41cc884e8a";
+      name = "kmousetool-20.12.0.tar.xz";
     };
   };
   kmouth = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmouth-20.08.3.tar.xz";
-      sha256 = "0ajhnl1sjllfb42nyafpirmlgcs6waqp8qxvgsz5dk5zkb8daqmr";
-      name = "kmouth-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmouth-20.12.0.tar.xz";
+      sha256 = "1a97bd05b8776d8dca074252e4c34317686f93628a5eed623fadd8600d8bb228";
+      name = "kmouth-20.12.0.tar.xz";
     };
   };
   kmplot = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kmplot-20.08.3.tar.xz";
-      sha256 = "0cv7q1wmbb3fkf4s6ns4q1il5zr4q02b3xghpp661ma82d8jhjcy";
-      name = "kmplot-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kmplot-20.12.0.tar.xz";
+      sha256 = "d5ac4d6cc79fdbf4d073588a3b9e20bfb69a115b38e6516c6e1823a29e507cbd";
+      name = "kmplot-20.12.0.tar.xz";
     };
   };
   knavalbattle = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/knavalbattle-20.08.3.tar.xz";
-      sha256 = "1028i8zl5ynm3vvqajsms2hq8gmmjmjc5dc6r3jyh6r964vxq3nq";
-      name = "knavalbattle-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/knavalbattle-20.12.0.tar.xz";
+      sha256 = "9892c53e387d61a5caa536e0fee4f35d017deefbb57a40c6062b18bb1571380f";
+      name = "knavalbattle-20.12.0.tar.xz";
     };
   };
   knetwalk = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/knetwalk-20.08.3.tar.xz";
-      sha256 = "13pspvi2p68irpbr3f2ck78qmvfl3vahm5qjw2fwhidhpindf9nl";
-      name = "knetwalk-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/knetwalk-20.12.0.tar.xz";
+      sha256 = "5ff242b71a0f261018ce2ae5b9d0aa37635ced7352ff084ef1edc5bb0d901318";
+      name = "knetwalk-20.12.0.tar.xz";
     };
   };
   knights = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/knights-20.08.3.tar.xz";
-      sha256 = "0zqb87mr2x085hi3r9cvdrx2kvxmclh4ffi1ajcb8v1f79wiwzin";
-      name = "knights-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/knights-20.12.0.tar.xz";
+      sha256 = "0b3787ca018f221eb6182953ea4f2c2c573e4231e4dfae2582405574bdde576a";
+      name = "knights-20.12.0.tar.xz";
     };
   };
   knotes = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/knotes-20.08.3.tar.xz";
-      sha256 = "0ysw8js2s6njilg4v4vqrl1bzcmqvk42l68pzvyflr112zviqz28";
-      name = "knotes-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/knotes-20.12.0.tar.xz";
+      sha256 = "084ec065435b6a74973396d6bb2322321fad5c81875615e3cdc7272b40ed4e2b";
+      name = "knotes-20.12.0.tar.xz";
     };
   };
   kolf = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kolf-20.08.3.tar.xz";
-      sha256 = "1ywyny8iq2sxglsvpgw6p3w3w567k6cw6waywfcfy0lcnfarg1n0";
-      name = "kolf-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kolf-20.12.0.tar.xz";
+      sha256 = "20c8de0ca5f08385a5a9a94fe8df021ebffe3683872145a226edb592ff35f7d2";
+      name = "kolf-20.12.0.tar.xz";
     };
   };
   kollision = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kollision-20.08.3.tar.xz";
-      sha256 = "1l8a32bni40jz5jna0ip9ggbx7zp1hhiw2mip7v8f6qc4arbknl8";
-      name = "kollision-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kollision-20.12.0.tar.xz";
+      sha256 = "cb3c61ab261b6583d7f82d6dde3db55a324142a2c05f0bd0d392df1f9d5a1ea0";
+      name = "kollision-20.12.0.tar.xz";
     };
   };
   kolourpaint = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kolourpaint-20.08.3.tar.xz";
-      sha256 = "0d64gnnb553rxscr8710h5bx8ijxd87jrbix07k41y79i5x60irh";
-      name = "kolourpaint-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kolourpaint-20.12.0.tar.xz";
+      sha256 = "d80940e27155304aa0842fa3c08d72f8e383eb45beff49dc1a66b12b030be4ca";
+      name = "kolourpaint-20.12.0.tar.xz";
     };
   };
   kompare = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kompare-20.08.3.tar.xz";
-      sha256 = "0r9m2vcw9hbdkfdy24pfpqs2b5r0jyxh1ma2h66hfv4ycd470ilc";
-      name = "kompare-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kompare-20.12.0.tar.xz";
+      sha256 = "6d838d59031dc91cbd0f690b881ec3b35e70e63a921c5454f709520f8646576a";
+      name = "kompare-20.12.0.tar.xz";
     };
   };
   konqueror = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/konqueror-20.08.3.tar.xz";
-      sha256 = "1ssjj83jcbcq8i7wx5zd12z7crh2zg6awbpy38maq3c7747nqz7k";
-      name = "konqueror-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/konqueror-20.12.0.tar.xz";
+      sha256 = "485d139eabfa5bde9be01cdd349867c9b7a68775a72d5396fd4f4d1e7d4865d8";
+      name = "konqueror-20.12.0.tar.xz";
     };
   };
   konquest = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/konquest-20.08.3.tar.xz";
-      sha256 = "1wq0j02dzdah6yhx8r2cg191617hid9fs780yr317fprkwkgb8cb";
-      name = "konquest-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/konquest-20.12.0.tar.xz";
+      sha256 = "9096973444fb0ca93380374ba515011ec19eb7d5fe5f9461011d93bd0d90dc52";
+      name = "konquest-20.12.0.tar.xz";
     };
   };
   konsole = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/konsole-20.08.3.tar.xz";
-      sha256 = "0jjidy756x8n456qbm977a73l8229kk8i489jh52296k8pkh6yjx";
-      name = "konsole-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/konsole-20.12.0.tar.xz";
+      sha256 = "6d3ba8a4e5baeda3f8b380f122313de1421836892994f1ddf0e6872696598d59";
+      name = "konsole-20.12.0.tar.xz";
     };
   };
   kontact = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kontact-20.08.3.tar.xz";
-      sha256 = "0qasgxvq7xps0zxk4hf2sizmy90mxyq70m2pq49pq17ij2pa9ynl";
-      name = "kontact-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kontact-20.12.0.tar.xz";
+      sha256 = "6ffcb5f0bcea355d8f16555fbf26e7b2ccba7dabe7b8e24be6d8f02020275877";
+      name = "kontact-20.12.0.tar.xz";
     };
   };
   kontactinterface = {
-    version = "20.08.3";
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/kontactinterface-20.12.0.tar.xz";
+      sha256 = "cf947c8cde12af33c25bd1fcca9a7f25828b75b25c38ea5250a1b4a9d5d188bb";
+      name = "kontactinterface-20.12.0.tar.xz";
+    };
+  };
+  kontrast = {
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kontactinterface-20.08.3.tar.xz";
-      sha256 = "1ah2814js08sm49ykarqdw7z03w4fbym5cc4vwmzimcvh2bc78j3";
-      name = "kontactinterface-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kontrast-20.12.0.tar.xz";
+      sha256 = "b5cc97ee0c1c2bde2249c2dd286570bb3d7da9cc563cf6d7c2c3478cb1dc8389";
+      name = "kontrast-20.12.0.tar.xz";
+    };
+  };
+  konversation = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/konversation-20.12.0.tar.xz";
+      sha256 = "d933d6b2f3dab4633cf58f5ea7b961cb8a7886d09263f9199fa7228eaadf5e8c";
+      name = "konversation-20.12.0.tar.xz";
     };
   };
   kopete = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kopete-20.08.3.tar.xz";
-      sha256 = "1lsab66k0xq1g0w0cxcpadmf9kkc09x8wwbv4i8y3aj2mn7849gh";
-      name = "kopete-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kopete-20.12.0.tar.xz";
+      sha256 = "f6d3daf864004b5739c967c49c30bef1ca8fc5b266977705379499a1b2d7feda";
+      name = "kopete-20.12.0.tar.xz";
     };
   };
   korganizer = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/korganizer-20.08.3.tar.xz";
-      sha256 = "112h6vn2y9d3q3z62cwg3zrak3xgx9affibc9cvr6fzhp4z0x9ps";
-      name = "korganizer-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/korganizer-20.12.0.tar.xz";
+      sha256 = "3e6d4d54dda36b174cb531a6c9a542734a8f564bb6971d40549bf09baecfbb2c";
+      name = "korganizer-20.12.0.tar.xz";
+    };
+  };
+  kosmindoormap = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/kosmindoormap-20.12.0.tar.xz";
+      sha256 = "c1c1de825cc0dddce608372c8046b667b3f2154330205a8e824fe63dfbab49e2";
+      name = "kosmindoormap-20.12.0.tar.xz";
     };
   };
   kpat = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kpat-20.08.3.tar.xz";
-      sha256 = "1id4b9jkphi8pp29gc2vb3n9f0g8kl9yy5v8cnyv3jq673aj0fs9";
-      name = "kpat-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kpat-20.12.0.tar.xz";
+      sha256 = "c00f9afeb7b2d4e37e626a9379df08f30077d0c1965a674795b099dd11588d8f";
+      name = "kpat-20.12.0.tar.xz";
     };
   };
   kpimtextedit = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kpimtextedit-20.08.3.tar.xz";
-      sha256 = "1m4r5zbhbjvj3za78xfp3dibyf7mp9gan5ir5zd0k2p7adp3i652";
-      name = "kpimtextedit-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kpimtextedit-20.12.0.tar.xz";
+      sha256 = "64fb748137768b0450c202dfccaf085eb5711b5394283b73c39bc4a2c0a269e6";
+      name = "kpimtextedit-20.12.0.tar.xz";
     };
   };
   kpkpass = {
-    version = "20.08.3";
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/kpkpass-20.12.0.tar.xz";
+      sha256 = "a337c2e374d1b2e820b921911484425aabd4fe864fd5c8103931b7294d3617ec";
+      name = "kpkpass-20.12.0.tar.xz";
+    };
+  };
+  kpmcore = {
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kpkpass-20.08.3.tar.xz";
-      sha256 = "0zw3xx5mi38za0xbvld97f5bqvwwgyz47kybyrdm7jrhvmmiiiis";
-      name = "kpkpass-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kpmcore-20.12.0.tar.xz";
+      sha256 = "9227c3a06e18e31271b630e0f1de7c7c3ddabe9cca7b6f8cb24c5c800a52d79e";
+      name = "kpmcore-20.12.0.tar.xz";
+    };
+  };
+  kpublictransport = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/kpublictransport-20.12.0.tar.xz";
+      sha256 = "9defb083b87b06ee721d10f9d201e6f5ee76547620ceab1bb76b1f2c17308c67";
+      name = "kpublictransport-20.12.0.tar.xz";
     };
   };
   kqtquickcharts = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kqtquickcharts-20.08.3.tar.xz";
-      sha256 = "0l7v8vrc7by0w0yshnh21jaqhspmhkvm5cd0hpay6jc9v2azkcf3";
-      name = "kqtquickcharts-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kqtquickcharts-20.12.0.tar.xz";
+      sha256 = "6034c27b6f75c7fba7c4bf468661022d8f7f38cf2728af82095b2de41eab2cb1";
+      name = "kqtquickcharts-20.12.0.tar.xz";
     };
   };
   krdc = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/krdc-20.08.3.tar.xz";
-      sha256 = "1g9lxdldljh5a2s4g7g9b98lij168l99ah0vr6nvdl53n35pfr8n";
-      name = "krdc-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/krdc-20.12.0.tar.xz";
+      sha256 = "c5c73594018f3774ff828ff0e90c22e79bf5b7a9a41447b2d8bd27c6eee62b4a";
+      name = "krdc-20.12.0.tar.xz";
     };
   };
   kreversi = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kreversi-20.08.3.tar.xz";
-      sha256 = "0d3y072q61xcik9lf0pz0c9njvarwlvf6hqv5fp5jyqaf2902pmi";
-      name = "kreversi-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kreversi-20.12.0.tar.xz";
+      sha256 = "9c6ab533fca996ef12b5c49578113daef5b416059a9ada238837f1c778e86afe";
+      name = "kreversi-20.12.0.tar.xz";
     };
   };
   krfb = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/krfb-20.08.3.tar.xz";
-      sha256 = "13nypbcdhh53wq72w59z5q46a09g1w4yyi1pmsjwa8r7jnk8cafk";
-      name = "krfb-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/krfb-20.12.0.tar.xz";
+      sha256 = "8327804ccbdffefa7cc29f64d953d423843abe33e2af62d2a367a0645ea42e54";
+      name = "krfb-20.12.0.tar.xz";
     };
   };
   kross-interpreters = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kross-interpreters-20.08.3.tar.xz";
-      sha256 = "0mr5vpbbcv66s6dyrrypy1ai6ba744z8cn4r0iwys35p6am075qj";
-      name = "kross-interpreters-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kross-interpreters-20.12.0.tar.xz";
+      sha256 = "4bb0b7f2e071ec6a63ca85defa8a0951c827fd7dab69d090a014f8eadad1ad2b";
+      name = "kross-interpreters-20.12.0.tar.xz";
     };
   };
   kruler = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kruler-20.08.3.tar.xz";
-      sha256 = "1vhl8acccdqfdj7lci8r2mig9qf1js4f8v7b4fqljpnc3gdg8749";
-      name = "kruler-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kruler-20.12.0.tar.xz";
+      sha256 = "4976fdef20abc10e05122f6d284f0b3cd187ce7bf56a3ae286ad693a5d6e259c";
+      name = "kruler-20.12.0.tar.xz";
     };
   };
   kshisen = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kshisen-20.08.3.tar.xz";
-      sha256 = "1vy8qh8s60a4ikyw3sh4cbr3p3fk35d4dwdqc263gn4skyrsb1l9";
-      name = "kshisen-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kshisen-20.12.0.tar.xz";
+      sha256 = "cb3dbf3c8dae6aa4ea1b591cc8e5964ff53e3e5e8d5b8aaedeb1c5191cc83cc3";
+      name = "kshisen-20.12.0.tar.xz";
     };
   };
   ksirk = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksirk-20.08.3.tar.xz";
-      sha256 = "1kxc1b05r8x6pvaiwpvjpgrr88qkm5qs4d3s1ym8rki60c724qpl";
-      name = "ksirk-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksirk-20.12.0.tar.xz";
+      sha256 = "415846803df9bd2180d2b865efd6fa0a2deffb5ac95435e0038c7dd341b5c783";
+      name = "ksirk-20.12.0.tar.xz";
     };
   };
   ksmtp = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksmtp-20.08.3.tar.xz";
-      sha256 = "1p9clzvmsym2fijwvs3s0zqx57bk82mlks52j5ni3il6lvklaayc";
-      name = "ksmtp-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksmtp-20.12.0.tar.xz";
+      sha256 = "39682dc5464fd269c75eb67a363ae438ed1e3e0af0d1cb6a742dd6fe17e437f7";
+      name = "ksmtp-20.12.0.tar.xz";
     };
   };
   ksnakeduel = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksnakeduel-20.08.3.tar.xz";
-      sha256 = "03ydbwknn20gadjpwcw0z8zw777hgj8j10w4gvp2dwpb07rdg1pn";
-      name = "ksnakeduel-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksnakeduel-20.12.0.tar.xz";
+      sha256 = "9feb7336aa46192c5336ac39fc1be698bf0e029fd0ca21dcdbbf0f8b8a78e656";
+      name = "ksnakeduel-20.12.0.tar.xz";
     };
   };
   kspaceduel = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kspaceduel-20.08.3.tar.xz";
-      sha256 = "1ii3lnxd11d3ihl8j1abh9qn9q0qq8ra9hbrwjs5df2kk36bnirj";
-      name = "kspaceduel-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kspaceduel-20.12.0.tar.xz";
+      sha256 = "51b5aab6328c8c41705730fe9b4640a697657ca15a8c5754a84cb8f8bc813daa";
+      name = "kspaceduel-20.12.0.tar.xz";
     };
   };
   ksquares = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksquares-20.08.3.tar.xz";
-      sha256 = "1ch7lbylzb9ngdzvpzqq5f30gkm2l4rzk6iqa8xm53rawr7jjqcy";
-      name = "ksquares-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksquares-20.12.0.tar.xz";
+      sha256 = "3e0c04117526e121668d4b5482e2f68d0bdcf3f373a76466e07c0aea17180d32";
+      name = "ksquares-20.12.0.tar.xz";
     };
   };
   ksudoku = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksudoku-20.08.3.tar.xz";
-      sha256 = "0hnqbd3krxi3zwj8p4n9ydhwfwhw8wljhjdfv0llv0nhj1wb89p9";
-      name = "ksudoku-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksudoku-20.12.0.tar.xz";
+      sha256 = "22bc6360666ebabffc58f09b1cd3e330d7c57257d7e33ad2ba3687a98ecf465e";
+      name = "ksudoku-20.12.0.tar.xz";
     };
   };
   ksystemlog = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ksystemlog-20.08.3.tar.xz";
-      sha256 = "11fc2mn4hkcibpxp7s2gihpp05yix7ws84a0bm6vjiqlidmrk192";
-      name = "ksystemlog-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ksystemlog-20.12.0.tar.xz";
+      sha256 = "dd485238d4c2cd0ab2c603d5fc4ec60c6f4603ee5e3876cca577011cd0749508";
+      name = "ksystemlog-20.12.0.tar.xz";
     };
   };
   kteatime = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kteatime-20.08.3.tar.xz";
-      sha256 = "1vj738s2a7nnrvxi847mdmn1vg79kh9k8gqaflcwnvyxanf6n4f7";
-      name = "kteatime-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kteatime-20.12.0.tar.xz";
+      sha256 = "fabef94581df93d805c69b62407599a4adf8fe504b60e3c2479db22223e0e9ee";
+      name = "kteatime-20.12.0.tar.xz";
     };
   };
   ktimer = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktimer-20.08.3.tar.xz";
-      sha256 = "1rc1z93s24b7p2ixr4xbpg0sj8ls90gzfijwj9f8b0lrwd905ysv";
-      name = "ktimer-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktimer-20.12.0.tar.xz";
+      sha256 = "9a9ec2385c39b4f225bc07071de2c708cba77ec0d69543250a70003fcb2edf89";
+      name = "ktimer-20.12.0.tar.xz";
     };
   };
   ktnef = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktnef-20.08.3.tar.xz";
-      sha256 = "1lj93sqyi522k91jiyf7d26vx5sgn5njhyaf8plsfz5rj82dw1m4";
-      name = "ktnef-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktnef-20.12.0.tar.xz";
+      sha256 = "755307e99f7ced99695a19d3beceb074c0479db2670b8feed3c25b5b1f274f97";
+      name = "ktnef-20.12.0.tar.xz";
+    };
+  };
+  ktorrent = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/ktorrent-20.12.0.tar.xz";
+      sha256 = "e4b55c47ceea349e8cc248b74e27ae42c53cd48dc6bfcf416519c7bb5a399749";
+      name = "ktorrent-20.12.0.tar.xz";
     };
   };
   ktouch = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktouch-20.08.3.tar.xz";
-      sha256 = "1ssxd7f75866rn5k192bnm016d8674q13ibcgmaxqsmr7wqkyd39";
-      name = "ktouch-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktouch-20.12.0.tar.xz";
+      sha256 = "22ae749d176ab2aba408f670579bd993c84156d1d757e9ddf38aa43e156717e9";
+      name = "ktouch-20.12.0.tar.xz";
     };
   };
   ktp-accounts-kcm = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-accounts-kcm-20.08.3.tar.xz";
-      sha256 = "0039svbzx7fphyk6cw4hb8k4h7l6q31pbwvp6pvls450rycz8i8y";
-      name = "ktp-accounts-kcm-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-accounts-kcm-20.12.0.tar.xz";
+      sha256 = "a3229b8619a01f96bc7683deec8b838278efdf96dcea98c00d47b5524704c6fd";
+      name = "ktp-accounts-kcm-20.12.0.tar.xz";
     };
   };
   ktp-approver = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-approver-20.08.3.tar.xz";
-      sha256 = "1kqsdw7vkcd0ka98y2r7qz7dp5hsrr2m8k1xlh3gpj7fdxpla2bh";
-      name = "ktp-approver-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-approver-20.12.0.tar.xz";
+      sha256 = "f29357db106e493a2f32be6c64201aeeba0c21e64c349df9f5f0c9e8de547239";
+      name = "ktp-approver-20.12.0.tar.xz";
     };
   };
   ktp-auth-handler = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-auth-handler-20.08.3.tar.xz";
-      sha256 = "0wbhg458ysipwma8sygimasq71sbrzmx3vwqi51ai8y5hwrx04j4";
-      name = "ktp-auth-handler-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-auth-handler-20.12.0.tar.xz";
+      sha256 = "9b414f1eeb7b3ceecf357f4feabc8a963bab372fc0c4c3f36d7a890cf1883b18";
+      name = "ktp-auth-handler-20.12.0.tar.xz";
     };
   };
   ktp-call-ui = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-call-ui-20.08.3.tar.xz";
-      sha256 = "1fh8bz9kc6f8v28x12xp3vw19swgcq07zyjzhd6qcnwf1bv6gl7i";
-      name = "ktp-call-ui-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-call-ui-20.12.0.tar.xz";
+      sha256 = "2deabfe55dcc55c2342e2fd2281f040fcd3a4f979b4f5a0f6ff9ff907784110a";
+      name = "ktp-call-ui-20.12.0.tar.xz";
     };
   };
   ktp-common-internals = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-common-internals-20.08.3.tar.xz";
-      sha256 = "193yx4g1fwlwysy5scb7m24wqmvwmfyyb9sv7arw7zn5czlg480z";
-      name = "ktp-common-internals-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-common-internals-20.12.0.tar.xz";
+      sha256 = "f8e893bb3aa2cf72dc6408105935751d7c9a97aa414cd7ab449e6d3d8a6b433f";
+      name = "ktp-common-internals-20.12.0.tar.xz";
     };
   };
   ktp-contact-list = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-contact-list-20.08.3.tar.xz";
-      sha256 = "0093z17r1xqlb1zlgxfayrnrkyl8zmnnasfd8i97dx712wmbbxxa";
-      name = "ktp-contact-list-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-contact-list-20.12.0.tar.xz";
+      sha256 = "a40a66654a88895834f89a67fea6874a7d623eb5390440b6dfd6076c83ab7a87";
+      name = "ktp-contact-list-20.12.0.tar.xz";
     };
   };
   ktp-contact-runner = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-contact-runner-20.08.3.tar.xz";
-      sha256 = "063jylnq3gm0s0jh1xs6b591a161sb6gdi840l40mqlhhg7i8x55";
-      name = "ktp-contact-runner-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-contact-runner-20.12.0.tar.xz";
+      sha256 = "fec5769b48b9edefd594a1f49a671bf7bc77191e481e48bc795c2f4866f1ec5b";
+      name = "ktp-contact-runner-20.12.0.tar.xz";
     };
   };
   ktp-desktop-applets = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-desktop-applets-20.08.3.tar.xz";
-      sha256 = "1i69qzfa455phjnd5ycflyggcbq7ycn2cc7a3ni5195isjzq6r6s";
-      name = "ktp-desktop-applets-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-desktop-applets-20.12.0.tar.xz";
+      sha256 = "e7eacd6cf7cd5600be8aec7cb40c2dffb714025c14586f2957ee692da5b7c168";
+      name = "ktp-desktop-applets-20.12.0.tar.xz";
     };
   };
   ktp-filetransfer-handler = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-filetransfer-handler-20.08.3.tar.xz";
-      sha256 = "0a26ziacl3fkd0a0h1579jnwjzjlsz0zymj9k4da4sb60zad5y72";
-      name = "ktp-filetransfer-handler-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-filetransfer-handler-20.12.0.tar.xz";
+      sha256 = "f2082fca6c70f5b6ccc30163b47a2d12cc0e149d4a46066fd7d412965d2a9004";
+      name = "ktp-filetransfer-handler-20.12.0.tar.xz";
     };
   };
   ktp-kded-module = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-kded-module-20.08.3.tar.xz";
-      sha256 = "105vh6b7a0v02arksbwxn30slpcg11cpvb7dqmvf041iyr13sqsv";
-      name = "ktp-kded-module-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-kded-module-20.12.0.tar.xz";
+      sha256 = "56e8dbb1673801c99e9760e1de2e61303d155d3ca813b5967512c7f4a004716d";
+      name = "ktp-kded-module-20.12.0.tar.xz";
     };
   };
   ktp-send-file = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-send-file-20.08.3.tar.xz";
-      sha256 = "08pp3029jplc6rcbav40cgy787gn3jjl312gbgvnwzglxaqvcg4b";
-      name = "ktp-send-file-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-send-file-20.12.0.tar.xz";
+      sha256 = "3f97d06b4b8a924e1ea9fa96f24e0d8d93e5c5cf872612103e36550663657448";
+      name = "ktp-send-file-20.12.0.tar.xz";
     };
   };
   ktp-text-ui = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktp-text-ui-20.08.3.tar.xz";
-      sha256 = "1anxl9wa5ndyi9r9w0kpivx8nv1xpx28xjvkdplkc75cc1wl88sw";
-      name = "ktp-text-ui-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktp-text-ui-20.12.0.tar.xz";
+      sha256 = "25fd230f5fb4e688750df6fa13953c1b398372fe4846ba65541693d4e74cc395";
+      name = "ktp-text-ui-20.12.0.tar.xz";
     };
   };
   ktuberling = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/ktuberling-20.08.3.tar.xz";
-      sha256 = "0q6ynmn6w5q65a77fq8n9vxqswrimln22b1zfgxmb2i3qwnhkrmz";
-      name = "ktuberling-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/ktuberling-20.12.0.tar.xz";
+      sha256 = "215a1158bd0dcac7cd0fec2a88d08aa381c3804059b3bc9a11179c47294e9b56";
+      name = "ktuberling-20.12.0.tar.xz";
     };
   };
   kturtle = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kturtle-20.08.3.tar.xz";
-      sha256 = "0riv76vwvz94zixqhhwkxw8sz2r2xqai39yh9hr31d28q9rza384";
-      name = "kturtle-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kturtle-20.12.0.tar.xz";
+      sha256 = "bf60bff1b207857faa9f970099e447d04962ce8c09018c10f5e6dd07f381e68d";
+      name = "kturtle-20.12.0.tar.xz";
     };
   };
   kubrick = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kubrick-20.08.3.tar.xz";
-      sha256 = "03k73gr33dr3va69vc70fsfcdwkqz70bg87yk2l2j33x8wsgl4wx";
-      name = "kubrick-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kubrick-20.12.0.tar.xz";
+      sha256 = "f88a4f43a9ba7640bc08c47435532d48ebe20a8c79ef2211d05a1fd3f8f57540";
+      name = "kubrick-20.12.0.tar.xz";
     };
   };
   kwalletmanager = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kwalletmanager-20.08.3.tar.xz";
-      sha256 = "1l07vxl2x3jl8553rbvr3p0k3rc95nmrw4vhxxynl3102xshrg5i";
-      name = "kwalletmanager-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kwalletmanager-20.12.0.tar.xz";
+      sha256 = "8253d2bdba00c8e016572296de60452fd0f82944e175d7914d7527131e74b8ee";
+      name = "kwalletmanager-20.12.0.tar.xz";
     };
   };
   kwave = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kwave-20.08.3.tar.xz";
-      sha256 = "0zk8ik03qcc6y0vhpih8sk2jpkxwxalmqmaan2767k9h92grdpc8";
-      name = "kwave-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kwave-20.12.0.tar.xz";
+      sha256 = "0448a54a0a48953dfaf9f8ac5b0cc4fde4ceb407063eee724b2ade1e69cc9d45";
+      name = "kwave-20.12.0.tar.xz";
     };
   };
   kwordquiz = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/kwordquiz-20.08.3.tar.xz";
-      sha256 = "1kiqk3xyd0l7kqdxqjqs8mw4drcdbdri9xxi5gcav57ndcinknqb";
-      name = "kwordquiz-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/kwordquiz-20.12.0.tar.xz";
+      sha256 = "e8b6eb31abee41e190775a4cb9d36631e1ca93e796b9efa074751dc248f87b66";
+      name = "kwordquiz-20.12.0.tar.xz";
     };
   };
   libgravatar = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libgravatar-20.08.3.tar.xz";
-      sha256 = "09dvx2rb1j7q4r0gkbhz0vjk8ya3njqprpjqdhwcq7xwc2j9h0hr";
-      name = "libgravatar-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libgravatar-20.12.0.tar.xz";
+      sha256 = "8800c4a5270725abcaa1bc2c1739e5f5e8a56e403419581946dee7994a1df375";
+      name = "libgravatar-20.12.0.tar.xz";
     };
   };
   libkcddb = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkcddb-20.08.3.tar.xz";
-      sha256 = "0r36hs79hmq0znsds0d04lj7ffs6l2d866kyn1z1fdwr9b3crirg";
-      name = "libkcddb-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkcddb-20.12.0.tar.xz";
+      sha256 = "a922f201a9366f66ab3292f3f9e34d03fbd0183a6c23d8b5bd3730b69c567b25";
+      name = "libkcddb-20.12.0.tar.xz";
     };
   };
   libkcompactdisc = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkcompactdisc-20.08.3.tar.xz";
-      sha256 = "1nglk3kbx5czqla3cnpnf1fk71pf2cl9h6rgb40ak1xw4z31d456";
-      name = "libkcompactdisc-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkcompactdisc-20.12.0.tar.xz";
+      sha256 = "e74c0a2952ab93213482851a2cf2bc3299f33614467d73054f871e26d6092078";
+      name = "libkcompactdisc-20.12.0.tar.xz";
     };
   };
   libkdcraw = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkdcraw-20.08.3.tar.xz";
-      sha256 = "1806i99qsrmixdg5b0hyi8h55fk00q6wxsnrblbwcmsb268jddp7";
-      name = "libkdcraw-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkdcraw-20.12.0.tar.xz";
+      sha256 = "99926c46cbf77aa28da63b0a625980d47beb5291ce00f6a187d77e37e9752e5a";
+      name = "libkdcraw-20.12.0.tar.xz";
     };
   };
   libkdegames = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkdegames-20.08.3.tar.xz";
-      sha256 = "1ccbcwwqb53bgqlr1rq9plpw21mipxp8rsi1f7l0p1jzpw054p08";
-      name = "libkdegames-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkdegames-20.12.0.tar.xz";
+      sha256 = "48a019d871a99ae903b8dd01482473aae32d10d55cac918f2b8626e37958688b";
+      name = "libkdegames-20.12.0.tar.xz";
     };
   };
   libkdepim = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkdepim-20.08.3.tar.xz";
-      sha256 = "1v77g02v5sdqprh8psx5xpjgf8v91il60ca59yivm5jvc3hdf3f6";
-      name = "libkdepim-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkdepim-20.12.0.tar.xz";
+      sha256 = "587265834c1c05877e6a48fe1687e1907378cad10b3a13cc691ec5227b467a10";
+      name = "libkdepim-20.12.0.tar.xz";
     };
   };
   libkeduvocdocument = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkeduvocdocument-20.08.3.tar.xz";
-      sha256 = "0ghkx6x5sn5fl934ybhl32knwv9zky0n1vkjw2w93lpms45xmw76";
-      name = "libkeduvocdocument-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkeduvocdocument-20.12.0.tar.xz";
+      sha256 = "a6df8eb7f5269f4853bee0491c6cd9d15631e734f67dddc17d7e9091443e049e";
+      name = "libkeduvocdocument-20.12.0.tar.xz";
     };
   };
   libkexiv2 = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkexiv2-20.08.3.tar.xz";
-      sha256 = "1lh3947w6xgzl2r1wm6m4kd478q6bv89f0c3c38ldv30imfw7rfl";
-      name = "libkexiv2-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkexiv2-20.12.0.tar.xz";
+      sha256 = "534a28648861f1d10e46a5b95c4c7dc27eb2028bf1e0cddd9814237d9c8d114c";
+      name = "libkexiv2-20.12.0.tar.xz";
     };
   };
   libkgapi = {
-    version = "20.08.3";
-    src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkgapi-20.08.3.tar.xz";
-      sha256 = "1kmgf9v9rvb67l7aw5xsx7v44l4pz8rl6p09lk26irq7gd4k68la";
-      name = "libkgapi-20.08.3.tar.xz";
-    };
-  };
-  libkgeomap = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkgeomap-20.08.3.tar.xz";
-      sha256 = "14ipksxnvgk2s1sw7a70153iy9aik9mf4i7k8y3pzdr3l3155ayk";
-      name = "libkgeomap-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkgapi-20.12.0.tar.xz";
+      sha256 = "da3f183df9ae5efde8244a0558203a27d0905e94b6af8721e570ad9820c31009";
+      name = "libkgapi-20.12.0.tar.xz";
     };
   };
   libkipi = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkipi-20.08.3.tar.xz";
-      sha256 = "1b5qby7xm926qnzrf1zpb89fwx1a2syhqnznmdjxifj499p1jqjb";
-      name = "libkipi-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkipi-20.12.0.tar.xz";
+      sha256 = "efb8b33f495a7481e2d1b69954980761f7f267dbc1d287cd1f77fe970d04b42e";
+      name = "libkipi-20.12.0.tar.xz";
     };
   };
   libkleo = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkleo-20.08.3.tar.xz";
-      sha256 = "1d6dal4qnrikg6ma2ird4b2sdivqqkkhamvd3s1srcxppc3aiq79";
-      name = "libkleo-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkleo-20.12.0.tar.xz";
+      sha256 = "9da666931763520582047cf472dac436b6efac076f0245befc0f884658c6f91e";
+      name = "libkleo-20.12.0.tar.xz";
     };
   };
   libkmahjongg = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkmahjongg-20.08.3.tar.xz";
-      sha256 = "0xabp1vzbzs52m3bb9nzm1d9md1n4j4pr13izn6nv28ja7477nnm";
-      name = "libkmahjongg-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkmahjongg-20.12.0.tar.xz";
+      sha256 = "d8bd7cf2ac1cf3e5c2616849eaddc513c2a8f45c795ad53c75254e7cdcfa9282";
+      name = "libkmahjongg-20.12.0.tar.xz";
     };
   };
   libkomparediff2 = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libkomparediff2-20.08.3.tar.xz";
-      sha256 = "0nk0jkf0jwaz1yqzzp44c6xyjgw42gclkcvw8w61w1f8sdl40wb8";
-      name = "libkomparediff2-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libkomparediff2-20.12.0.tar.xz";
+      sha256 = "8b92b729d2d1c7998b22ffd6a7ae95f46954785d4855ce6cfa7a1fb401cf66ec";
+      name = "libkomparediff2-20.12.0.tar.xz";
     };
   };
   libksane = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libksane-20.08.3.tar.xz";
-      sha256 = "0d2cnmvk16g1vnx9jd7jvp3bpw07ss54khmhqip8iskkvcfll9j0";
-      name = "libksane-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libksane-20.12.0.tar.xz";
+      sha256 = "5bc01f05a55e1d97a45352b9f708af25e09324618836b8a60c59fa2c6e77d066";
+      name = "libksane-20.12.0.tar.xz";
     };
   };
   libksieve = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/libksieve-20.08.3.tar.xz";
-      sha256 = "0bhpdqynazssql2iivvpb9l8npa441345gcn59fc0va6barl9sam";
-      name = "libksieve-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/libksieve-20.12.0.tar.xz";
+      sha256 = "45698fe9b04b1c400094aef80920acbbf9a811e64db5a3ea3d821cc7c1578da7";
+      name = "libksieve-20.12.0.tar.xz";
+    };
+  };
+  libktorrent = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/libktorrent-20.12.0.tar.xz";
+      sha256 = "3780a29f401c02b1851d39fcad4697cc105371a70fefa28fde090830c66968e7";
+      name = "libktorrent-20.12.0.tar.xz";
     };
   };
   lokalize = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/lokalize-20.08.3.tar.xz";
-      sha256 = "0iab8sd1qh7h0zna7lc3v43z6rcmxba9v4nynhl5miiac4r6ddr8";
-      name = "lokalize-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/lokalize-20.12.0.tar.xz";
+      sha256 = "c3229f3fa876e6b096b29d9b578ecf9bfd93d5ff46ab23df4edfdf821f2c2fde";
+      name = "lokalize-20.12.0.tar.xz";
     };
   };
   lskat = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/lskat-20.08.3.tar.xz";
-      sha256 = "1rcmh592w5gd5b69czfxycypidj74y2d91cw92rccariadz9vnjz";
-      name = "lskat-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/lskat-20.12.0.tar.xz";
+      sha256 = "914afb2cd3ad905f5f232d4904775dce3de8913c10704c34ee924f626effe9f1";
+      name = "lskat-20.12.0.tar.xz";
     };
   };
   mailcommon = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/mailcommon-20.08.3.tar.xz";
-      sha256 = "0bhs60cz4qcrqkmw2sm6cd2laq8lzj9vcwi8kjqkajsidh342wdv";
-      name = "mailcommon-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/mailcommon-20.12.0.tar.xz";
+      sha256 = "d5601ae3b93f37216c726b8b0173b7af2023a29e9116c3c3fcf574cd944b76ce";
+      name = "mailcommon-20.12.0.tar.xz";
     };
   };
   mailimporter = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/mailimporter-20.08.3.tar.xz";
-      sha256 = "0w6yfgqx0adlkwx32vmb23kl6n50737jiabmad3pnhqw8rv41h80";
-      name = "mailimporter-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/mailimporter-20.12.0.tar.xz";
+      sha256 = "7b7b184ce4d9e59686f9d87c6e86869bae3dfec6e44d9af3370febc3bc206b73";
+      name = "mailimporter-20.12.0.tar.xz";
     };
   };
   marble = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/marble-20.08.3.tar.xz";
-      sha256 = "1xpxgy724z97k063fdk0l3mrl8i6nvnhj35b4987jqji76i92ffb";
-      name = "marble-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/marble-20.12.0.tar.xz";
+      sha256 = "aa5a7891a7f8d0b6b9abdcbc99fc4dc783f6b93e898b3b9fcbe69b7348c1eb85";
+      name = "marble-20.12.0.tar.xz";
+    };
+  };
+  markdownpart = {
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/markdownpart-20.12.0.tar.xz";
+      sha256 = "49d1c972a3ded86e52b464f811ec21554cc74024c967470caaa8ed1c1ba93e57";
+      name = "markdownpart-20.12.0.tar.xz";
     };
   };
   mbox-importer = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/mbox-importer-20.08.3.tar.xz";
-      sha256 = "1qh0f93df228cqlcqdwc7g6im3g0gkfmzir3ccsmb5iv0ygvjl6f";
-      name = "mbox-importer-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/mbox-importer-20.12.0.tar.xz";
+      sha256 = "74a71d17f33cc81400bdadccb1e5905f87dac5ea40a8e8da5bc8ea1ee3cd350b";
+      name = "mbox-importer-20.12.0.tar.xz";
     };
   };
   messagelib = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/messagelib-20.08.3.tar.xz";
-      sha256 = "16amni6qrq96h8jr313gc7k9frwr20d4pk9y2i61a1xm2w3xsqd4";
-      name = "messagelib-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/messagelib-20.12.0.tar.xz";
+      sha256 = "b0a126d2544b3cdfb025caca6374dad2708e9112fe4118f8a94684a9c15fc3f1";
+      name = "messagelib-20.12.0.tar.xz";
     };
   };
   minuet = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/minuet-20.08.3.tar.xz";
-      sha256 = "1l45g7labnyz0pkwcfhjl5a3ypr7cy3bsshr06ab85364yjwazvi";
-      name = "minuet-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/minuet-20.12.0.tar.xz";
+      sha256 = "ffd16fab1d009e77f0fb8fdcc857cede050d7b6371aca690cb40c5f7b8a5f1a4";
+      name = "minuet-20.12.0.tar.xz";
     };
   };
   okular = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/okular-20.08.3.tar.xz";
-      sha256 = "1q59ikcwsfgjc0202daingxv15iarnzba6szdncznzcafd6hhk9z";
-      name = "okular-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/okular-20.12.0.tar.xz";
+      sha256 = "972c5395dad9c47b0251237b476d569bcd21855710a1bf8ec50fa7e6f0472bce";
+      name = "okular-20.12.0.tar.xz";
     };
   };
   palapeli = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/palapeli-20.08.3.tar.xz";
-      sha256 = "107z3izfznrq7g5aqb5a7r8a4ibaia90g334d7wwvd7prm7hdgfp";
-      name = "palapeli-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/palapeli-20.12.0.tar.xz";
+      sha256 = "ab346cc16728808ae68b2edbbec9f3a9fecfd7a44521f4807854d2fec94bbf77";
+      name = "palapeli-20.12.0.tar.xz";
     };
   };
   parley = {
-    version = "20.08.3";
+    version = "20.12.0";
+    src = fetchurl {
+      url = "${mirror}/stable/release-service/20.12.0/src/parley-20.12.0.tar.xz";
+      sha256 = "18e30dccb7a5c47a1acbeca594fde7b9f4275129914aaad8e723e940af52f738";
+      name = "parley-20.12.0.tar.xz";
+    };
+  };
+  partitionmanager = {
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/parley-20.08.3.tar.xz";
-      sha256 = "0wli09zkk5z50y1gzp5wc9k056xjaadlq97j09lf6lqyg6kb56ya";
-      name = "parley-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/partitionmanager-20.12.0.tar.xz";
+      sha256 = "77e9edb7fac1f0a1798c0dcf1a422f4dabb710921a9026b4e1e06803ee2be31e";
+      name = "partitionmanager-20.12.0.tar.xz";
     };
   };
   picmi = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/picmi-20.08.3.tar.xz";
-      sha256 = "1lkpazsi9dyb2y9q5bk56d80x7x035rf4hdap25i8qfj3ilykv3w";
-      name = "picmi-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/picmi-20.12.0.tar.xz";
+      sha256 = "5fd7c2e38eac38a1471d42f0a2723756e06efecc8668fed1ff0c4069494dd8b5";
+      name = "picmi-20.12.0.tar.xz";
     };
   };
   pimcommon = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/pimcommon-20.08.3.tar.xz";
-      sha256 = "0mpl7li2y5xjzk4hdb85d1x7cz15cicd91c1krlw74q7pbrjinlq";
-      name = "pimcommon-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/pimcommon-20.12.0.tar.xz";
+      sha256 = "54c6e51730bc10c67bade70a67f2500aa4fe4d2db32572bff3fecc4f7ab85c5c";
+      name = "pimcommon-20.12.0.tar.xz";
     };
   };
   pim-data-exporter = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/pim-data-exporter-20.08.3.tar.xz";
-      sha256 = "0f08c16d3730fbdsbrwlr9w5c4l9xcmd1bdbv5m38h5r2ddlkvzr";
-      name = "pim-data-exporter-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/pim-data-exporter-20.12.0.tar.xz";
+      sha256 = "b4af9554e1f425798340f9d6e8fb70e31305faaf4f071e8a7195b993bbeb5f48";
+      name = "pim-data-exporter-20.12.0.tar.xz";
     };
   };
   pim-sieve-editor = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/pim-sieve-editor-20.08.3.tar.xz";
-      sha256 = "1falzw2a2v912fdzlyljsw9rcy1whrn9ys9ccrskkpvjn8y444x4";
-      name = "pim-sieve-editor-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/pim-sieve-editor-20.12.0.tar.xz";
+      sha256 = "07f940ffd38adc071d267f32bea9777d34b2ed33ac3177534d52e5e8daba3daf";
+      name = "pim-sieve-editor-20.12.0.tar.xz";
     };
   };
   poxml = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/poxml-20.08.3.tar.xz";
-      sha256 = "0gzg3vbsjrfhs1jg59g7b3gf3b4qajiffkb94njkz8v1f0fadlxp";
-      name = "poxml-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/poxml-20.12.0.tar.xz";
+      sha256 = "799af7bf24e336023f5f89e22593931a1f5d95fbcec3f65d39ab7de75d3e2e1a";
+      name = "poxml-20.12.0.tar.xz";
     };
   };
   print-manager = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/print-manager-20.08.3.tar.xz";
-      sha256 = "18nl9gpmzz4g9fqzyvbh858nxz23b2vyi505qacqvcrz13r0l78z";
-      name = "print-manager-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/print-manager-20.12.0.tar.xz";
+      sha256 = "da373dbc907eda513ee8d41b8b2b3a118d390bae62b829c77076f63b1c3168d3";
+      name = "print-manager-20.12.0.tar.xz";
     };
   };
   rocs = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/rocs-20.08.3.tar.xz";
-      sha256 = "0bd9x7kh2s4z79ff9byd3ly7k040c574zwrrgi8sq21yd531hxhj";
-      name = "rocs-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/rocs-20.12.0.tar.xz";
+      sha256 = "3f7016c98f37202d4bbd82fc62ff2afcdc60725957a522de2db2856528808458";
+      name = "rocs-20.12.0.tar.xz";
     };
   };
   signon-kwallet-extension = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/signon-kwallet-extension-20.08.3.tar.xz";
-      sha256 = "1s0syq9aw2q34k1wxrpjqqi12xay1h0vc4s2d8l184hzzg8qq71i";
-      name = "signon-kwallet-extension-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/signon-kwallet-extension-20.12.0.tar.xz";
+      sha256 = "7019c1b9b42930c2b0ab197674eeb435eccf6fef2aeda8b87a989479b1ee1e2e";
+      name = "signon-kwallet-extension-20.12.0.tar.xz";
     };
   };
   spectacle = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/spectacle-20.08.3.tar.xz";
-      sha256 = "16dwbsk9hik7gmz9s4x78hibz4x9d1fpx8x2i2giry5hwzknfcw4";
-      name = "spectacle-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/spectacle-20.12.0.tar.xz";
+      sha256 = "0efa48c9646c8df804d2dd474fbce7f131f3918d9acd10e43cf983f699768e1a";
+      name = "spectacle-20.12.0.tar.xz";
     };
   };
   step = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/step-20.08.3.tar.xz";
-      sha256 = "05ljsmgpra1az64yddy8idi46cv3afaf2v4n7d5j81a8vvlz7fj1";
-      name = "step-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/step-20.12.0.tar.xz";
+      sha256 = "98d07be949cbca0d6088d3de2383d596a01f74c16fac73192478c34e1ebe8cc1";
+      name = "step-20.12.0.tar.xz";
     };
   };
   svgpart = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/svgpart-20.08.3.tar.xz";
-      sha256 = "0wwq576dblqmfknr0qs8kskw7nar6hah95fqicdn97xdy4nvzhc6";
-      name = "svgpart-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/svgpart-20.12.0.tar.xz";
+      sha256 = "bc018419d05078f1ddf5b991c9c76448b1b1722dba914085553bde253b7895f5";
+      name = "svgpart-20.12.0.tar.xz";
     };
   };
   sweeper = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/sweeper-20.08.3.tar.xz";
-      sha256 = "0i4zvbljdzkj47vh8kizam7vsc9k7mvf8dqd2j6ixr4p0cqvw5a8";
-      name = "sweeper-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/sweeper-20.12.0.tar.xz";
+      sha256 = "2ec17afbe7f9f575cc8f6e1f8badfeb9b743b42a7d901bb54c01d6e84c95c454";
+      name = "sweeper-20.12.0.tar.xz";
     };
   };
   umbrello = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/umbrello-20.08.3.tar.xz";
-      sha256 = "1hh5gyggb4f3pjip8dfvx00hi83gj65c92jgzkzahj7p35mkplgl";
-      name = "umbrello-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/umbrello-20.12.0.tar.xz";
+      sha256 = "216bfa1bca11c28d41c3d2f8ba818b03090d138b00def56221d1901bff63b4b7";
+      name = "umbrello-20.12.0.tar.xz";
     };
   };
   yakuake = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/yakuake-20.08.3.tar.xz";
-      sha256 = "05zd2xm5vgrgz0bxbkh1mpiknlqzpzk5jb74lnd5x7wn5b80ngv0";
-      name = "yakuake-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/yakuake-20.12.0.tar.xz";
+      sha256 = "a1a1f914ffb4364ba57dd66daf9366aeb9da8fe0d14b4c41b5a7ad3befdcbb9c";
+      name = "yakuake-20.12.0.tar.xz";
     };
   };
   zeroconf-ioslave = {
-    version = "20.08.3";
+    version = "20.12.0";
     src = fetchurl {
-      url = "${mirror}/stable/release-service/20.08.3/src/zeroconf-ioslave-20.08.3.tar.xz";
-      sha256 = "1afga0liiy9n98kb0gmxzbb6ckhdgbrdc4ig1x9pwp98wr1fzmcg";
-      name = "zeroconf-ioslave-20.08.3.tar.xz";
+      url = "${mirror}/stable/release-service/20.12.0/src/zeroconf-ioslave-20.12.0.tar.xz";
+      sha256 = "04d70b4b504ff157dfb7c98a0512fe066d8ff901394883064626396c4dff9d14";
+      name = "zeroconf-ioslave-20.12.0.tar.xz";
     };
   };
 }
