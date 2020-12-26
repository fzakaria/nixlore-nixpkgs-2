From: "Andreas" <hamburger1984@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/40] kde-frameworks: 5.76 -> 5.77
Date: Sat, 26 Dec 2020 21:04:43 +0000
Message-ID: <107666.patch.75df12b4ee8e@nixpkgs.nixlore.dev>
In-Reply-To: <107666@nixpkgs.nixlore.dev>
References: <107666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107666/commits/75df12b4ee8ec01e4f0d6b1f49ce4a616259660d
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../libraries/kde-frameworks/fetch.sh         |   2 +-
 .../libraries/kde-frameworks/srcs.nix         | 664 +++++++++---------
 2 files changed, 333 insertions(+), 333 deletions(-)

diff --git a/pkgs/development/libraries/kde-frameworks/fetch.sh b/pkgs/development/libraries/kde-frameworks/fetch.sh
index 5c6ea732b690..81b26c4dce26 100644
--- a/pkgs/development/libraries/kde-frameworks/fetch.sh
+++ b/pkgs/development/libraries/kde-frameworks/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( https://download.kde.org/stable/frameworks/5.76/ -A '*.tar.xz' )
+WGET_ARGS=( https://download.kde.org/stable/frameworks/5.77/ )
diff --git a/pkgs/development/libraries/kde-frameworks/srcs.nix b/pkgs/development/libraries/kde-frameworks/srcs.nix
index dbc74b831125..c2a20a82f83e 100644
--- a/pkgs/development/libraries/kde-frameworks/srcs.nix
+++ b/pkgs/development/libraries/kde-frameworks/srcs.nix
@@ -4,667 +4,667 @@
 
 {
   attica = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/attica-5.76.0.tar.xz";
-      sha256 = "64b262f61935653b91a83f4d1c659e7dcaf575b12aa955fe16d8392adb256e22";
-      name = "attica-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/attica-5.77.0.tar.xz";
+      sha256 = "035869dd6ee0f0c66972be31c06030f2bb676bb9b85824bf1c8c1540e6313ebd";
+      name = "attica-5.77.0.tar.xz";
     };
   };
   baloo = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/baloo-5.76.0.tar.xz";
-      sha256 = "8ae9e6dd51c84150f7fc581ebf04617f3ee9e1f96e08df79d6f15ee29f5f95f9";
-      name = "baloo-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/baloo-5.77.0.tar.xz";
+      sha256 = "00cca6a11b48d6e5cf915d56959ed9087fa9264a8bdc771fc5e5aa5a105bc9db";
+      name = "baloo-5.77.0.tar.xz";
     };
   };
   bluez-qt = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/bluez-qt-5.76.0.tar.xz";
-      sha256 = "a3f99a10e5f018bac91b4bd88be23a6ea9399aa1ab29d16840d5ee2c20537835";
-      name = "bluez-qt-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/bluez-qt-5.77.0.tar.xz";
+      sha256 = "fb1d33265cb0beca0192b56b0592065ccdf5651b9d3c76b119f46cd523ec70e3";
+      name = "bluez-qt-5.77.0.tar.xz";
     };
   };
   breeze-icons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/breeze-icons-5.76.0.tar.xz";
-      sha256 = "d0211f0e6fa9137dbb42bcad1ac352bbfe793b6a3e6483adc2051b5c24a7851b";
-      name = "breeze-icons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/breeze-icons-5.77.0.tar.xz";
+      sha256 = "96ad021edd6999e632991bff286f13601b898dc623388e52e82b68b5ac0a0f82";
+      name = "breeze-icons-5.77.0.tar.xz";
     };
   };
   extra-cmake-modules = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/extra-cmake-modules-5.76.0.tar.xz";
-      sha256 = "4845e9e0a43ba15158c0cfdc7ab594e7d02692fab9083201715270a096704a32";
-      name = "extra-cmake-modules-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/extra-cmake-modules-5.77.0.tar.xz";
+      sha256 = "42f071f628b192122894026de20097cb0b3de411cb41c6935b48eb86ce992a65";
+      name = "extra-cmake-modules-5.77.0.tar.xz";
     };
   };
   frameworkintegration = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/frameworkintegration-5.76.0.tar.xz";
-      sha256 = "7ac6c070190ab4c0c2ac15a921886ed7f3b70d6a0b7c41766d21a913e9f086fb";
-      name = "frameworkintegration-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/frameworkintegration-5.77.0.tar.xz";
+      sha256 = "0637592b489ee1187ffa7af2fa8aff4dac184189abb797ee90fecdb5ff5e0ec5";
+      name = "frameworkintegration-5.77.0.tar.xz";
     };
   };
   kactivities = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kactivities-5.76.0.tar.xz";
-      sha256 = "efba13d0d720502bf8bee161b688ba21704f7c213c8b95da65b77b76c9cb3422";
-      name = "kactivities-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kactivities-5.77.0.tar.xz";
+      sha256 = "971179beb7b214edb9954cfe38b35a62331a7dad5cacd61b41401778c095dca2";
+      name = "kactivities-5.77.0.tar.xz";
     };
   };
   kactivities-stats = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kactivities-stats-5.76.0.tar.xz";
-      sha256 = "85bb432a10a48af505a457c7ccacffad7914835f94042472083e878cabcd2c14";
-      name = "kactivities-stats-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kactivities-stats-5.77.0.tar.xz";
+      sha256 = "42c98f90d70efbb4422eea35ccc2a41e5ebc585b5b51e3f5c7d6ae82af8d6925";
+      name = "kactivities-stats-5.77.0.tar.xz";
     };
   };
   kapidox = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kapidox-5.76.0.tar.xz";
-      sha256 = "8c6c9401059d34fa2d7f052e21387d803a1131a60fcd1305ddf5d5dfe22c6d97";
-      name = "kapidox-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kapidox-5.77.0.tar.xz";
+      sha256 = "ca75b2c66a90b9f1a8cbec40db9099cedbaf70db1b5f46947b79acc14375642e";
+      name = "kapidox-5.77.0.tar.xz";
     };
   };
   karchive = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/karchive-5.76.0.tar.xz";
-      sha256 = "503d33b247ae24260c73aac2c48601eb4f8be3f10c9149549ea5dd2d22082a2a";
-      name = "karchive-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/karchive-5.77.0.tar.xz";
+      sha256 = "2239af811b9205d9f4486791f4b25ff5ea299b3873021a646e1c8b9d44c2be36";
+      name = "karchive-5.77.0.tar.xz";
     };
   };
   kauth = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kauth-5.76.0.tar.xz";
-      sha256 = "c277a7ab750158a56381d8f74b8ebed5205b785eca2444c65cbf59d429958a89";
-      name = "kauth-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kauth-5.77.0.tar.xz";
+      sha256 = "b5a54ec41b1be0a72d710c43b8e00a7e3ac5e982c73da8ae48edf16cbc7c8c1e";
+      name = "kauth-5.77.0.tar.xz";
     };
   };
   kbookmarks = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kbookmarks-5.76.0.tar.xz";
-      sha256 = "ac5416f1ac21cb9e9fdf72a95de855a9891cea0ed7e1436a93c019b6c45af2af";
-      name = "kbookmarks-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kbookmarks-5.77.0.tar.xz";
+      sha256 = "20d1afd298227f4d45685a17816d7a41ef97e97a99ef816a7939226f92327923";
+      name = "kbookmarks-5.77.0.tar.xz";
     };
   };
   kcalendarcore = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcalendarcore-5.76.0.tar.xz";
-      sha256 = "e6fd390b8ba2a899e7abda3de8d9ab7e5155fede6bbee9ca2b302b931a0232ae";
-      name = "kcalendarcore-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcalendarcore-5.77.0.tar.xz";
+      sha256 = "6d529aab66431daa84d506619a31287b1c628b1bdff919db4e010214675730c7";
+      name = "kcalendarcore-5.77.0.tar.xz";
     };
   };
   kcmutils = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcmutils-5.76.0.tar.xz";
-      sha256 = "0ea51ea9e46e6359c76fe099fd2cd03c20891a1cad26ea156ca921a9f0869009";
-      name = "kcmutils-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcmutils-5.77.0.tar.xz";
+      sha256 = "85bc905e156a56042572403dfcf53a653bdee3c87c9c367042048f4761f1e684";
+      name = "kcmutils-5.77.0.tar.xz";
     };
   };
   kcodecs = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcodecs-5.76.0.tar.xz";
-      sha256 = "b4e1fe3247fdaf80f4414716f6fbcd42e8de04f64c8dd50bd13e9e9a78abf6e1";
-      name = "kcodecs-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcodecs-5.77.0.tar.xz";
+      sha256 = "c1b34aac21f6ab21e91e0e11f620949574678146f4407c853516c0f456e81fc4";
+      name = "kcodecs-5.77.0.tar.xz";
     };
   };
   kcompletion = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcompletion-5.76.0.tar.xz";
-      sha256 = "014c56172040bf3aa27f81a6bb433914a5c22d2dfb1f8566be4cce678d09193a";
-      name = "kcompletion-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcompletion-5.77.0.tar.xz";
+      sha256 = "2ed7c90a575de468fd025688e7aa566b30003f4e43b1d7ed0c5dacafa0abf3d4";
+      name = "kcompletion-5.77.0.tar.xz";
     };
   };
   kconfig = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kconfig-5.76.0.tar.xz";
-      sha256 = "153d3ed114954594b0dcc00e1317483609649c064203e6eb8b110686dbaba686";
-      name = "kconfig-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kconfig-5.77.0.tar.xz";
+      sha256 = "30e81a7d00cc862e9d07d0e6d0fa55b561641850b7aaffcf51d4b390f1eff981";
+      name = "kconfig-5.77.0.tar.xz";
     };
   };
   kconfigwidgets = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kconfigwidgets-5.76.0.tar.xz";
-      sha256 = "f8eed399008a041df2da9cc3f2313df11376b94c85472900b39b9d6abcabe6d4";
-      name = "kconfigwidgets-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kconfigwidgets-5.77.0.tar.xz";
+      sha256 = "5f4a6897ef58992d38e820e8b0112069aec2ef0e7b943eb14265482c4fb22cd1";
+      name = "kconfigwidgets-5.77.0.tar.xz";
     };
   };
   kcontacts = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcontacts-5.76.0.tar.xz";
-      sha256 = "4a9e3189b4ed1bc0231bf98cba134e78e5a692a14d202f0311f6e5c5190cfad5";
-      name = "kcontacts-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcontacts-5.77.0.tar.xz";
+      sha256 = "15200917e7c07fed424de0616ba6e6a31355286e0d3022409f1bb448cd62aaeb";
+      name = "kcontacts-5.77.0.tar.xz";
     };
   };
   kcoreaddons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcoreaddons-5.76.0.tar.xz";
-      sha256 = "fbab3e3e18f42922ecdc50138ed31f62007cafa902b959d89b1233b5557282d6";
-      name = "kcoreaddons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcoreaddons-5.77.0.tar.xz";
+      sha256 = "238e4cc422a62a2c3cb12915dbb52ad1a04be2ed13f59bfe3d1959266f08471d";
+      name = "kcoreaddons-5.77.0.tar.xz";
     };
   };
   kcrash = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kcrash-5.76.0.tar.xz";
-      sha256 = "c4e32254b22f1f02db556be2ad40000cc52cac2e30a35682af3c75ac69710993";
-      name = "kcrash-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kcrash-5.77.0.tar.xz";
+      sha256 = "bda5567aca769590fbdd96d82d64ef6200350e3c88029d26c7a3603ce880a84e";
+      name = "kcrash-5.77.0.tar.xz";
     };
   };
   kdav = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdav-5.76.0.tar.xz";
-      sha256 = "c6b1d32d9c976585e278c2061091ee90ef2d7feb29642f236a3941cea5ffae72";
-      name = "kdav-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdav-5.77.0.tar.xz";
+      sha256 = "8ec9230d4d6ce15ed4f146e4b22846185c0d3046ada8cf98bbdae9b913dd0da3";
+      name = "kdav-5.77.0.tar.xz";
     };
   };
   kdbusaddons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdbusaddons-5.76.0.tar.xz";
-      sha256 = "8e11b19e4a3d4ad8e4deda245eb51b7b77255cbacc07346e7074c8110b946e0a";
-      name = "kdbusaddons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdbusaddons-5.77.0.tar.xz";
+      sha256 = "f9c11ebd460ecc198d65b1c3e00dfd4121b6b2ac63dadb14189fee1f605d78bc";
+      name = "kdbusaddons-5.77.0.tar.xz";
     };
   };
   kdeclarative = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdeclarative-5.76.0.tar.xz";
-      sha256 = "3dfaa271a97be48e72d5fff0dd3c3c1995be3b9e7d0451b197b79418d76c4ce3";
-      name = "kdeclarative-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdeclarative-5.77.0.tar.xz";
+      sha256 = "2eaf59a4f73e7578c7b381078ca5ae920a3e8763433932277650707432104cb2";
+      name = "kdeclarative-5.77.0.tar.xz";
     };
   };
   kded = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kded-5.76.0.tar.xz";
-      sha256 = "2e94a4737ffc359d3614a1dff15b9727d54cb5fe639828946e0efcdcdbff3516";
-      name = "kded-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kded-5.77.0.tar.xz";
+      sha256 = "921308b8690ceffcb56abf9503da6c32a824ef0540d15ff619c23ff250fb295e";
+      name = "kded-5.77.0.tar.xz";
     };
   };
   kdelibs4support = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kdelibs4support-5.76.0.tar.xz";
-      sha256 = "b581273dfaebc5697eb7aa616d858119227dd6c5b781f216abdbff1d93076f0d";
-      name = "kdelibs4support-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kdelibs4support-5.77.0.tar.xz";
+      sha256 = "d62ebe8aaa63218b293bc77b68aa9e6394ca314d525f8b170692a9465a436f7c";
+      name = "kdelibs4support-5.77.0.tar.xz";
     };
   };
   kdesignerplugin = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kdesignerplugin-5.76.0.tar.xz";
-      sha256 = "5f9190e00761330c031310b94e195766e639115675081765050ddc55069a1b71";
-      name = "kdesignerplugin-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kdesignerplugin-5.77.0.tar.xz";
+      sha256 = "463fd7997e9177ca5f9b7a6533f8331960e51c6c8b7e88636e12267cd174b823";
+      name = "kdesignerplugin-5.77.0.tar.xz";
     };
   };
   kdesu = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdesu-5.76.0.tar.xz";
-      sha256 = "421ef43bd47c3eb6b05806af033276c19df20fd76a06b67fada529bb9c52e642";
-      name = "kdesu-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdesu-5.77.0.tar.xz";
+      sha256 = "bca5d64ab4d3f446c8c42f091b1982a83e80d4b810e0c00b1ae135a9751c632f";
+      name = "kdesu-5.77.0.tar.xz";
     };
   };
   kdewebkit = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kdewebkit-5.76.0.tar.xz";
-      sha256 = "cf7de765c5fcad0922a1bb9376b65cfb00eb3d29a0c4ed8ef43fc363abe906ba";
-      name = "kdewebkit-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kdewebkit-5.77.0.tar.xz";
+      sha256 = "91d8cf476f09620424a8e6d4940c2ceaad5d1fbab7cd36b0b14a2451c52067ff";
+      name = "kdewebkit-5.77.0.tar.xz";
     };
   };
   kdnssd = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdnssd-5.76.0.tar.xz";
-      sha256 = "9cc2979e56915b5c4d8f8e66053a41406bff46aefd65af1ab07d2b87d8f4a753";
-      name = "kdnssd-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdnssd-5.77.0.tar.xz";
+      sha256 = "9a94cce0d9e5557f83bc76ba6055a77867786c87c6ce723c8a66b6f3a3ecfd56";
+      name = "kdnssd-5.77.0.tar.xz";
     };
   };
   kdoctools = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kdoctools-5.76.0.tar.xz";
-      sha256 = "84ea7974d741e6261e8c269750367a00375c6111dbc542e917647d0267337ae4";
-      name = "kdoctools-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kdoctools-5.77.0.tar.xz";
+      sha256 = "a78c44534f85824ed8168670d2880d3735083129635109dfe54fc21f16fb6d44";
+      name = "kdoctools-5.77.0.tar.xz";
     };
   };
   kemoticons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kemoticons-5.76.0.tar.xz";
-      sha256 = "a50f69e62b342d6f058000ff1823569ab61d3310cb0020d848a78deaf20dff99";
-      name = "kemoticons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kemoticons-5.77.0.tar.xz";
+      sha256 = "0c87364ca0b7b0d409d4083ef8d086f0e67d5bc30ee8f5c8df722bc12e68a8b4";
+      name = "kemoticons-5.77.0.tar.xz";
     };
   };
   kfilemetadata = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kfilemetadata-5.76.0.tar.xz";
-      sha256 = "fa24758c93ce3df9f8ced4310dc0bf58e129b08e50f254daafa025afc9213d68";
-      name = "kfilemetadata-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kfilemetadata-5.77.0.tar.xz";
+      sha256 = "b011984183b45ac1f62cfae0bd59e3d91793e26b30998148dcfa9db110267491";
+      name = "kfilemetadata-5.77.0.tar.xz";
     };
   };
   kglobalaccel = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kglobalaccel-5.76.0.tar.xz";
-      sha256 = "3a846f783ccb68da1f152fb5778612c4ed14cd79c6b5929ef729cf59e47462d4";
-      name = "kglobalaccel-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kglobalaccel-5.77.0.tar.xz";
+      sha256 = "8b47d95a5a28f64f10b2c9c0b0befde64cdb609bb3d88276ecedf7b3ddfc1457";
+      name = "kglobalaccel-5.77.0.tar.xz";
     };
   };
   kguiaddons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kguiaddons-5.76.0.tar.xz";
-      sha256 = "bdaa2ed104bfa9c2ebd702f033935a83560e1d00c7302620a6ae52cb309c7125";
-      name = "kguiaddons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kguiaddons-5.77.0.tar.xz";
+      sha256 = "df674a64142d494345daed77cb64ab5b27960ebeda94ae30287bf311acaef63c";
+      name = "kguiaddons-5.77.0.tar.xz";
     };
   };
   kholidays = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kholidays-5.76.0.tar.xz";
-      sha256 = "2eeae5812b33b2527c27a137fee0d7ec66fe7164bd28afd0d2a8362f6114618b";
-      name = "kholidays-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kholidays-5.77.0.tar.xz";
+      sha256 = "076862b69b38d9f8bde71f2f3b083da113a38ea419143c20f5186a1065b70552";
+      name = "kholidays-5.77.0.tar.xz";
     };
   };
   khtml = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/khtml-5.76.0.tar.xz";
-      sha256 = "163139cf9ed9c43bba9532e64ae6376e8ced9b19ea8bb8235ff91c91c4c5a3f4";
-      name = "khtml-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/khtml-5.77.0.tar.xz";
+      sha256 = "36d648c3e50fbc43ee0fcd565e67e531e8029d6f0346c09cb0cb3d693825576e";
+      name = "khtml-5.77.0.tar.xz";
     };
   };
   ki18n = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/ki18n-5.76.0.tar.xz";
-      sha256 = "0e87bc1136e21f7860f15daa39e8d16e5a773995fce2b87b0cef0043c4ce0e7a";
-      name = "ki18n-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/ki18n-5.77.0.tar.xz";
+      sha256 = "b2e1b74dedc1a3af88f04c470922d1fafb892d5846ea91ad139d421070cff357";
+      name = "ki18n-5.77.0.tar.xz";
     };
   };
   kiconthemes = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kiconthemes-5.76.0.tar.xz";
-      sha256 = "3b3c4ab8369061418677c840963cc868dcecc2a4e57f0c73448e16a46773c7d3";
-      name = "kiconthemes-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kiconthemes-5.77.0.tar.xz";
+      sha256 = "735834671bd32f26da075d25f4209faac04fcc6af2f4090f99d055a3a277dc79";
+      name = "kiconthemes-5.77.0.tar.xz";
     };
   };
   kidletime = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kidletime-5.76.0.tar.xz";
-      sha256 = "0866fc98b5b045158742f03f5810909b24f1edf374a6014d476d67fe0466eb62";
-      name = "kidletime-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kidletime-5.77.0.tar.xz";
+      sha256 = "84e482e6c3af7fbb534547a87f49084cae1b9a4b6a7f3f26478f2c517d1b937e";
+      name = "kidletime-5.77.0.tar.xz";
     };
   };
   kimageformats = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kimageformats-5.76.0.tar.xz";
-      sha256 = "78ced2665f8918beb617b74962d188dcbb01a92a90ba49bfd173671bdb14e68d";
-      name = "kimageformats-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kimageformats-5.77.0.tar.xz";
+      sha256 = "04bb3d02a8d967869c102da04d0c8c9e651c8e54625eb5b126156fefcb1901b0";
+      name = "kimageformats-5.77.0.tar.xz";
     };
   };
   kinit = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kinit-5.76.0.tar.xz";
-      sha256 = "a5b63c10b4fc5efcbb5f92b7bce928b4a4880c0ad5d12ff12518106b09239546";
-      name = "kinit-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kinit-5.77.0.tar.xz";
+      sha256 = "58cbed51f7566b379726f46b18174f0dd9397bec77adc9face7263475110d56c";
+      name = "kinit-5.77.0.tar.xz";
     };
   };
   kio = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kio-5.76.0.tar.xz";
-      sha256 = "9351fc85c4020f2f77012e077f4f9d04d8f233e9b67f9b7619c9bc064714145b";
-      name = "kio-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kio-5.77.0.tar.xz";
+      sha256 = "237c85c9dbcfcd366290512005b0e8498c10f3b300524633bbc9319a8327a14f";
+      name = "kio-5.77.0.tar.xz";
     };
   };
   kirigami2 = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kirigami2-5.76.0.tar.xz";
-      sha256 = "90806125143807b74ee7f2fc74cd781d99b4e69ce5f15dcc28e1923f7a34a80a";
-      name = "kirigami2-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kirigami2-5.77.0.tar.xz";
+      sha256 = "aa4941f63e903ffdb029621739595c67acf02f16a2bca3657693c1fd5e503d96";
+      name = "kirigami2-5.77.0.tar.xz";
     };
   };
   kitemmodels = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kitemmodels-5.76.0.tar.xz";
-      sha256 = "53855ccdd1105aa792914f9c88f357039bf2394af8400beaaecd9729f70e9cb0";
-      name = "kitemmodels-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kitemmodels-5.77.0.tar.xz";
+      sha256 = "decc3f607a0b2e9e6d585188eb6664a2cf06646db50d4d60dce83d96a0456534";
+      name = "kitemmodels-5.77.0.tar.xz";
     };
   };
   kitemviews = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kitemviews-5.76.0.tar.xz";
-      sha256 = "b102cb67513d804fd7eed2ae20bb4ba679d38de4f236de6bc03709ff0c0bc001";
-      name = "kitemviews-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kitemviews-5.77.0.tar.xz";
+      sha256 = "1013c09c47b87c51b21e6cfe5a6ed112ba43ab9b18b8d41fe7ffe2214faf1b23";
+      name = "kitemviews-5.77.0.tar.xz";
     };
   };
   kjobwidgets = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kjobwidgets-5.76.0.tar.xz";
-      sha256 = "850b6af6c027476e594e6ed77ea0e531abb69ff726fce41b91e541fbee3ecedf";
-      name = "kjobwidgets-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kjobwidgets-5.77.0.tar.xz";
+      sha256 = "113fbf6c9e87e8eef727c3578a02845f99256e8ceca2d24640118ceafc7fed2e";
+      name = "kjobwidgets-5.77.0.tar.xz";
     };
   };
   kjs = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kjs-5.76.0.tar.xz";
-      sha256 = "829eb1308b9b07cdd07b34d80eb5e3fcf5225fa4816da19bce886add600bb62a";
-      name = "kjs-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kjs-5.77.0.tar.xz";
+      sha256 = "e8a776f1dae92bfe3c0cf0b60f1556b78ad20eb12f9ef149f1a484e7d29aafca";
+      name = "kjs-5.77.0.tar.xz";
     };
   };
   kjsembed = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kjsembed-5.76.0.tar.xz";
-      sha256 = "d7fe11b69445afe372388c5ab310d38ab69e203f3995136a948c9bbf9b8b4a88";
-      name = "kjsembed-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kjsembed-5.77.0.tar.xz";
+      sha256 = "fc7efebc3d7b40066e215ca61cc8e15e0d1e389706277c5f6b972b96020cf229";
+      name = "kjsembed-5.77.0.tar.xz";
     };
   };
   kmediaplayer = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kmediaplayer-5.76.0.tar.xz";
-      sha256 = "3185da877c2529c6e209cb382593bbb4778f80aee1b1a29b384b3f05ff99ed89";
-      name = "kmediaplayer-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kmediaplayer-5.77.0.tar.xz";
+      sha256 = "cd2c6a33aac3a8fd65e597d7287147f5e1a60cbb8318764a3776ca29b3314bbc";
+      name = "kmediaplayer-5.77.0.tar.xz";
     };
   };
   knewstuff = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/knewstuff-5.76.0.tar.xz";
-      sha256 = "d6589b420204d1133997f33b598324c839ec6a0db96936e2e51b7b156cafbc6b";
-      name = "knewstuff-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/knewstuff-5.77.0.tar.xz";
+      sha256 = "d031fe85c8870d1fd99d7a0252f06169d078be803bd6a70338403b624c7b70bc";
+      name = "knewstuff-5.77.0.tar.xz";
     };
   };
   knotifications = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/knotifications-5.76.0.tar.xz";
-      sha256 = "56a7daf4951b3564e244d8ba48d443e78c6d703d9d4ccc280c56d0c986de47a2";
-      name = "knotifications-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/knotifications-5.77.0.tar.xz";
+      sha256 = "f288fe163a9297011af9f2d147e6516f07c1ed68ff0546cc0cf65e858bb40265";
+      name = "knotifications-5.77.0.tar.xz";
     };
   };
   knotifyconfig = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/knotifyconfig-5.76.0.tar.xz";
-      sha256 = "9f98834a9b8135a60a5d67e7ac45229a668a889d42a14c2ca5365885acd2370e";
-      name = "knotifyconfig-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/knotifyconfig-5.77.0.tar.xz";
+      sha256 = "29ba27263e4b33990685cced7bb2d8288cd3370adda1e1df7335e1cd9d1d5d99";
+      name = "knotifyconfig-5.77.0.tar.xz";
     };
   };
   kpackage = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kpackage-5.76.0.tar.xz";
-      sha256 = "97791ef08ca18892d6aa6a50fa0a87ae72cad10de9f17e3fb503a370de829772";
-      name = "kpackage-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kpackage-5.77.0.tar.xz";
+      sha256 = "e91f8dd81f4d2f5730ec444eb8acbe7e1891fa31df2fe01886ae0012d9ec2bd3";
+      name = "kpackage-5.77.0.tar.xz";
     };
   };
   kparts = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kparts-5.76.0.tar.xz";
-      sha256 = "c516b5c1f2bca4a109dc2d186ef6729c1ad53a242877dfe942b84f131e93412d";
-      name = "kparts-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kparts-5.77.0.tar.xz";
+      sha256 = "3afdf8472d0e1aa991f4395d08bcc6836512c1da0fef9634087bca695df4e77d";
+      name = "kparts-5.77.0.tar.xz";
     };
   };
   kpeople = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kpeople-5.76.0.tar.xz";
-      sha256 = "25c03e48a0951f2d17556912893f55750ffbc1333b07b9b42e2ff0bb571b6545";
-      name = "kpeople-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kpeople-5.77.0.tar.xz";
+      sha256 = "c7f40eea87062d585fe70504e5e83d81df3fd71f63ea8bf3b04dd35419348f26";
+      name = "kpeople-5.77.0.tar.xz";
     };
   };
   kplotting = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kplotting-5.76.0.tar.xz";
-      sha256 = "536e0eb7b35700ffe91fccce37386f9b97214cd9bd41bea7f2bb333a49d7ec9e";
-      name = "kplotting-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kplotting-5.77.0.tar.xz";
+      sha256 = "32226573989c105d84a324174d31a1ed4c7cbf57a75341873cd8fe5692d7a2e8";
+      name = "kplotting-5.77.0.tar.xz";
     };
   };
   kpty = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kpty-5.76.0.tar.xz";
-      sha256 = "faa143bdceb02156ba2f989128376b97161c9799952a3517240816a42abe1ac7";
-      name = "kpty-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kpty-5.77.0.tar.xz";
+      sha256 = "904bf61cda153f092fc5e2d089a00d73152c2dca6f7a0035f3978d9a7322f1e1";
+      name = "kpty-5.77.0.tar.xz";
     };
   };
   kquickcharts = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kquickcharts-5.76.0.tar.xz";
-      sha256 = "65e79e0b4a8f1bca579931d0c0f8345c58f27319bf332e05a32ec930b8e519c2";
-      name = "kquickcharts-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kquickcharts-5.77.0.tar.xz";
+      sha256 = "267b7d53a49f9e15d2d3e144f1d352ccc5eacb00286539294e0e8537206fd59b";
+      name = "kquickcharts-5.77.0.tar.xz";
     };
   };
   kross = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kross-5.76.0.tar.xz";
-      sha256 = "15591f2a50f995bcaf17ef72662851c805d4644f13848387f056f686b77c5291";
-      name = "kross-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kross-5.77.0.tar.xz";
+      sha256 = "7e48494f1383f91b2bf448692db2f3bafc123275daaf4a5b37d7dfd141380d31";
+      name = "kross-5.77.0.tar.xz";
     };
   };
   krunner = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/krunner-5.76.0.tar.xz";
-      sha256 = "08c8addcdd3dac87472e84bd14c6d02b99f98c5efbbda7802de92286105dcdda";
-      name = "krunner-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/krunner-5.77.0.tar.xz";
+      sha256 = "5381bf1d4eb68eb448d2e5b92e4e86edb2727acdea44c31ffc499862417ed5b4";
+      name = "krunner-5.77.0.tar.xz";
     };
   };
   kservice = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kservice-5.76.0.tar.xz";
-      sha256 = "ef7715e5d3e0bf4fc2d28a7713913a1283fb9c658b3c3536a6db8da649d185bf";
-      name = "kservice-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kservice-5.77.0.tar.xz";
+      sha256 = "942f50329be3a6dc727fe7c01dc8e61aede65c4050798388e6bedb60c21ab8aa";
+      name = "kservice-5.77.0.tar.xz";
     };
   };
   ktexteditor = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/ktexteditor-5.76.0.tar.xz";
-      sha256 = "6f937b7af06562a238f091deef9c4332e94311a697af8466b7f091720eaab2b2";
-      name = "ktexteditor-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/ktexteditor-5.77.0.tar.xz";
+      sha256 = "ccc5ea0c2bcbef3babbef727fc604361b1f7ddcf68829353846f315576e84033";
+      name = "ktexteditor-5.77.0.tar.xz";
     };
   };
   ktextwidgets = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/ktextwidgets-5.76.0.tar.xz";
-      sha256 = "a104e894cf21c245a6c22e6f2c38fdbbdb094cb7fde3d7ebff801bfd73af4c84";
-      name = "ktextwidgets-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/ktextwidgets-5.77.0.tar.xz";
+      sha256 = "8371accab994192f1505b3bb4805badd751fabd4e8a8ca66cadbc039a253f0f2";
+      name = "ktextwidgets-5.77.0.tar.xz";
     };
   };
   kunitconversion = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kunitconversion-5.76.0.tar.xz";
-      sha256 = "31fa05b082ec3a42c831b840cbc086f97c5e49c05a71af29ab35b9727320990c";
-      name = "kunitconversion-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kunitconversion-5.77.0.tar.xz";
+      sha256 = "0c2e206a3ee7c13944cf4d293f71a27944df8bd9d7acf14ca7ff946e225ed2d5";
+      name = "kunitconversion-5.77.0.tar.xz";
     };
   };
   kwallet = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kwallet-5.76.0.tar.xz";
-      sha256 = "5addd560d3f650fbb43cd9c8c9e964c2d6893fa45ac53420b711f6bbb4e7a4fc";
-      name = "kwallet-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kwallet-5.77.0.tar.xz";
+      sha256 = "e33272fedd9d8b1c008e35e2bae3963355e4f8b5ddfab8d6d06c63ddbddad8a0";
+      name = "kwallet-5.77.0.tar.xz";
     };
   };
   kwayland = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kwayland-5.76.0.tar.xz";
-      sha256 = "eee72a5f57a2f5c6ab5f1717aa3eb5a9089240794a5e40c6d85bdc37fa3027a7";
-      name = "kwayland-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kwayland-5.77.0.tar.xz";
+      sha256 = "a88f2e98c74ed5c3d4c9c54b6321d79deaa72c339bfad96ad74e5442029d7b0a";
+      name = "kwayland-5.77.0.tar.xz";
     };
   };
   kwidgetsaddons = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kwidgetsaddons-5.76.0.tar.xz";
-      sha256 = "ab7aa94bb1f63e5bea5cf461349c1add96fd608a73c5b7c9d374e6bf035fcac6";
-      name = "kwidgetsaddons-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kwidgetsaddons-5.77.0.tar.xz";
+      sha256 = "c72094fdad6740280513ff27477003839f20555071817337d3bf5c95761d7ae4";
+      name = "kwidgetsaddons-5.77.0.tar.xz";
     };
   };
   kwindowsystem = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kwindowsystem-5.76.0.tar.xz";
-      sha256 = "8dced74012bed3f33c3c51874aa9c3a57093573c1c0e263b758cefa96c26f7b7";
-      name = "kwindowsystem-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kwindowsystem-5.77.0.tar.xz";
+      sha256 = "064d31310a8568fb1900c19b955176e245d96f0b42061c15c20bc2e2a7ab4f82";
+      name = "kwindowsystem-5.77.0.tar.xz";
     };
   };
   kxmlgui = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/kxmlgui-5.76.0.tar.xz";
-      sha256 = "73ae838fb79f97243bea36d438e9bc45315183bbb6b08ab5173c822cfcb4dd82";
-      name = "kxmlgui-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/kxmlgui-5.77.0.tar.xz";
+      sha256 = "ae6df2146464ea403d33e8b0e4b69579428bf76c1e13f5fffb8634a65da930f1";
+      name = "kxmlgui-5.77.0.tar.xz";
     };
   };
   kxmlrpcclient = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/portingAids/kxmlrpcclient-5.76.0.tar.xz";
-      sha256 = "66fe826a81cd266ee57ba814cb8c7adfa00aa9112cb55714db061a82895ee8de";
-      name = "kxmlrpcclient-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/portingAids/kxmlrpcclient-5.77.0.tar.xz";
+      sha256 = "c90d1add0252915f1c94c4f22360f73b779a8c5c30e04a8155f103317e841f89";
+      name = "kxmlrpcclient-5.77.0.tar.xz";
     };
   };
   modemmanager-qt = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/modemmanager-qt-5.76.0.tar.xz";
-      sha256 = "5782b71f60b825244dc017989a4de515eb9eb5cc4edfe494a14ea62d3ac40cd1";
-      name = "modemmanager-qt-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/modemmanager-qt-5.77.0.tar.xz";
+      sha256 = "259d860b5f914802e26cd0354afc3da32fa0a631735b463a4445e70777b40ca7";
+      name = "modemmanager-qt-5.77.0.tar.xz";
     };
   };
   networkmanager-qt = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/networkmanager-qt-5.76.0.tar.xz";
-      sha256 = "5920862a843898ed169cc61a8f27dd87cb64dd505ec300d95ab8967da89f2f90";
-      name = "networkmanager-qt-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/networkmanager-qt-5.77.0.tar.xz";
+      sha256 = "9f8e4937565e4bc9e29aa316aef5e1a4efcc53860c313f12eb24dab54194d3dd";
+      name = "networkmanager-qt-5.77.0.tar.xz";
     };
   };
   oxygen-icons5 = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/oxygen-icons5-5.76.0.tar.xz";
-      sha256 = "95ca95bada43281d09cce000c9cd645af67592205c971052b3e0c27aef9c95b1";
-      name = "oxygen-icons5-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/oxygen-icons5-5.77.0.tar.xz";
+      sha256 = "3caf812346adc7c5b91769fc77a6b4e91ccf764c755b84146a88f2fc46be538e";
+      name = "oxygen-icons5-5.77.0.tar.xz";
     };
   };
   plasma-framework = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/plasma-framework-5.76.0.tar.xz";
-      sha256 = "5bea341bc7b22ffa6a78bf7475c25b138150314c96b3d5154d8bccc532be242a";
-      name = "plasma-framework-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/plasma-framework-5.77.0.tar.xz";
+      sha256 = "11678e5274d10a4ca3730a2441c8b555eb527d2a66606bd35fa1f15f667ae985";
+      name = "plasma-framework-5.77.0.tar.xz";
     };
   };
   prison = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/prison-5.76.0.tar.xz";
-      sha256 = "6c369efc354f8f3a0e08b0de565fd523f1480d563bec0d19382e9ab01f3efb78";
-      name = "prison-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/prison-5.77.0.tar.xz";
+      sha256 = "d2dd8566de361ff469ba0f03eb3a21ac9ffae13781f866d34e5ce7e44ef19c65";
+      name = "prison-5.77.0.tar.xz";
     };
   };
   purpose = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/purpose-5.76.0.tar.xz";
-      sha256 = "fd0edb0e7ba8b5336436848fe2452ff98c1b5bf2c49ea7744a8c0038d4e8887d";
-      name = "purpose-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/purpose-5.77.0.tar.xz";
+      sha256 = "bc48dbaa200336dafb5519ff63adf01c6bd22737a8c8423103e9c2d305f0f674";
+      name = "purpose-5.77.0.tar.xz";
     };
   };
   qqc2-desktop-style = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/qqc2-desktop-style-5.76.0.tar.xz";
-      sha256 = "76d2f85f6f99157aec26e6797889f1b99035a337e8aa12029c222f3d48288ef3";
-      name = "qqc2-desktop-style-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/qqc2-desktop-style-5.77.0.tar.xz";
+      sha256 = "bb9736691e19ec72138035f46cb7e1d760b07ee9f8946c421c3b611c3ffe028d";
+      name = "qqc2-desktop-style-5.77.0.tar.xz";
     };
   };
   solid = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/solid-5.76.0.tar.xz";
-      sha256 = "7958d047c8bd7622f91541acbe2d554c222218419ee18f395059a09fb90d264d";
-      name = "solid-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/solid-5.77.0.tar.xz";
+      sha256 = "67d066bcaadffa98960346639e8adacf7a3253fdc10d085d32b9c43fba59d921";
+      name = "solid-5.77.0.tar.xz";
     };
   };
   sonnet = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/sonnet-5.76.0.tar.xz";
-      sha256 = "cb6bacae27cfa3f8b3ce300b18efe16730783f143c4a7fccfa634f528262ef9b";
-      name = "sonnet-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/sonnet-5.77.0.tar.xz";
+      sha256 = "d092461a6a86811ab749459cc2079903616d4f839e73762b60019b5454db9068";
+      name = "sonnet-5.77.0.tar.xz";
     };
   };
   syndication = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/syndication-5.76.0.tar.xz";
-      sha256 = "239ec30ff8f7ad2911ecc6b9b9c32f2b44c6cad634900105936ae56bf96d6292";
-      name = "syndication-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/syndication-5.77.0.tar.xz";
+      sha256 = "e3eaacfe43e07b8d25a188cfbe31c59ad57b2f942871b33d924f800abe91d6f8";
+      name = "syndication-5.77.0.tar.xz";
     };
   };
   syntax-highlighting = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/syntax-highlighting-5.76.0.tar.xz";
-      sha256 = "3cb61a8c478b76f797db53ed9e8a16c6e70bb1c564f05938680db81c3062bab3";
-      name = "syntax-highlighting-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/syntax-highlighting-5.77.0.tar.xz";
+      sha256 = "36898baf86dce80ff125a6b2ae33afee497a61e06711aaa7ef7e0bec390bb6a4";
+      name = "syntax-highlighting-5.77.0.tar.xz";
     };
   };
   threadweaver = {
-    version = "5.76.0";
+    version = "5.77.0";
     src = fetchurl {
-      url = "${mirror}/stable/frameworks/5.76/threadweaver-5.76.0.tar.xz";
-      sha256 = "8bc0cc4507b4cd7398e18cce8519b4a65b0367e7d22c4faae034a57346297039";
-      name = "threadweaver-5.76.0.tar.xz";
+      url = "${mirror}/stable/frameworks/5.77/threadweaver-5.77.0.tar.xz";
+      sha256 = "4f898107074943f103fd9d4ee2b82cddcb705382424bd47fcca21b11c167d8f2";
+      name = "threadweaver-5.77.0.tar.xz";
     };
   };
 }
