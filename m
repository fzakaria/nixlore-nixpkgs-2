From: "Milan Hauth" <milahu@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] qt6: 6.2.0 -> 6.2.1
Date: Sat, 16 Oct 2021 14:45:33 +0000
Message-ID: <141883.patch.cb47709d0639@nixpkgs.nixlore.dev>
In-Reply-To: <141883@nixpkgs.nixlore.dev>
References: <141883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141883/commits/cb47709d0639b069822d9d401b856ccb51a7faa0
X-GitHub-Login: milahu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/qt-6/6.2/fetch.sh |   2 +-
 pkgs/development/libraries/qt-6/6.2/srcs.nix | 248 +++++++++----------
 2 files changed, 125 insertions(+), 125 deletions(-)

diff --git a/pkgs/development/libraries/qt-6/6.2/fetch.sh b/pkgs/development/libraries/qt-6/6.2/fetch.sh
index bcd7fdbe4de0..2266e9e52b43 100644
--- a/pkgs/development/libraries/qt-6/6.2/fetch.sh
+++ b/pkgs/development/libraries/qt-6/6.2/fetch.sh
@@ -1 +1 @@
-WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.0/submodules/ -A '*.tar.xz' )
+WGET_ARGS=( http://download.qt.io/official_releases/qt/6.2/6.2.1/submodules/ -A '*.tar.xz' )
diff --git a/pkgs/development/libraries/qt-6/6.2/srcs.nix b/pkgs/development/libraries/qt-6/6.2/srcs.nix
index ec98d7b45ed2..846d07f7de31 100644
--- a/pkgs/development/libraries/qt-6/6.2/srcs.nix
+++ b/pkgs/development/libraries/qt-6/6.2/srcs.nix
@@ -4,251 +4,251 @@
 
 {
   qt3d = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qt3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "304352ae74fc8e7fe50a822413d69094efb25f15a2323e083a2a53dc5a43a6c6";
-      name = "qt3d-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qt3d-everywhere-src-6.2.1.tar.xz";
+      sha256 = "730c0e8e1a1a59c4acbeca68e206bab14ef770f5dacb94b84103a82243cfeeb3";
+      name = "qt3d-everywhere-src-6.2.1.tar.xz";
     };
   };
   qt5compat = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qt5compat-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c2e2f058ecee36a96c1b15937badeda9b7b03eb5278fa01af4ff386c4f1854fb";
-      name = "qt5compat-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qt5compat-everywhere-src-6.2.1.tar.xz";
+      sha256 = "3865c031450a3c2616de1e20104ca9470ac5447adf51faa918f8b01a2c425de7";
+      name = "qt5compat-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtactiveqt = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtactiveqt-everywhere-src-6.2.0.tar.xz";
-      sha256 = "ed991638e27e2e8eac487c2002845827097d1e66397100eea2061d8ad790ded2";
-      name = "qtactiveqt-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtactiveqt-everywhere-src-6.2.1.tar.xz";
+      sha256 = "26f5e3638e171e9aa2c8c82267328bd1fa8a31bad154638bd9d41b2db51bedf1";
+      name = "qtactiveqt-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtbase = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtbase-everywhere-src-6.2.0.tar.xz";
-      sha256 = "fdfff0716d093bcb6bcd53746ce1d3c9701a6bf3326d47813866d43949b47769";
-      name = "qtbase-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtbase-everywhere-src-6.2.1.tar.xz";
+      sha256 = "2c5f07b5c3ea27d3fc1a46686ea3fb6724f94dddf1fb007de3eb0bdb87429079";
+      name = "qtbase-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtcharts = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtcharts-everywhere-src-6.2.0.tar.xz";
-      sha256 = "9114d4e05e63f5b9d5f07d53d72bf2fbfb22ffae283cc98d3371d73f04b6f4fc";
-      name = "qtcharts-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtcharts-everywhere-src-6.2.1.tar.xz";
+      sha256 = "f92ad16abd382a1488e6aafa129d88887a14300cb0f237fe37bca9173cf5a688";
+      name = "qtcharts-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtconnectivity = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtconnectivity-everywhere-src-6.2.0.tar.xz";
-      sha256 = "4c689100bb43f78a7e30380296376b7f4dff356d9a02b0bba97362d6b497649c";
-      name = "qtconnectivity-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtconnectivity-everywhere-src-6.2.1.tar.xz";
+      sha256 = "8dcc366b0f5f124b20bf25e1b207a5ae4b75e45c62d2cc1f4dce138075c2714e";
+      name = "qtconnectivity-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtdatavis3d = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdatavis3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "e089295b8e33ded025ac27fff0b7e43ee91b2df0b8887431ab2236538e07db9e";
-      name = "qtdatavis3d-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtdatavis3d-everywhere-src-6.2.1.tar.xz";
+      sha256 = "bfcf311df531498705786d0a689ae50a26169ce7db5da10e97ab579815bfb009";
+      name = "qtdatavis3d-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtdeclarative = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdeclarative-everywhere-src-6.2.0.tar.xz";
-      sha256 = "46737feceb9e54d63ad0c87a08d33f08ca58f4b8920ccefad8f1ebd64f0d1270";
-      name = "qtdeclarative-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtdeclarative-everywhere-src-6.2.1.tar.xz";
+      sha256 = "5aeb841a5665f79672a302569754ea7d541c69102c551707e43489e797213c71";
+      name = "qtdeclarative-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtdoc = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtdoc-everywhere-src-6.2.0.tar.xz";
-      sha256 = "cf2e3757e084fa542fb5059b7227e222852f82a9cda15024e428091400bba674";
-      name = "qtdoc-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtdoc-everywhere-src-6.2.1.tar.xz";
+      sha256 = "c30eb5742317dc52c5b93cbcc62c9a66af83df4e33177111d68e98211ee745e0";
+      name = "qtdoc-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtimageformats = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtimageformats-everywhere-src-6.2.0.tar.xz";
-      sha256 = "fdaa35536c3d0f8f5f313d0d52dedfbf6d8fcd81a82d6a56f473253f135072ad";
-      name = "qtimageformats-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtimageformats-everywhere-src-6.2.1.tar.xz";
+      sha256 = "df61dc1a517988bfa123117c78a7dbeda859cbb6d9cbd080ce60058277bca3df";
+      name = "qtimageformats-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtlocation = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtlocation-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c627f85afbffe18b91e9081e9a4867b79c81a0ea24a683a2d5847c55097b5426";
-      name = "qtlocation-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtlocation-everywhere-src-6.2.1.tar.xz";
+      sha256 = "a99e92c762d45b17e14685cd8a3c1564a3da0ce1cfd1a68ffd5b3fd7c409dcad";
+      name = "qtlocation-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtlottie = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtlottie-everywhere-src-6.2.0.tar.xz";
-      sha256 = "aa129261d409b5d935221acd6e38f56d68eac5e467a1990c96c654e81a2522ff";
-      name = "qtlottie-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtlottie-everywhere-src-6.2.1.tar.xz";
+      sha256 = "6f896b47aa3c9a0ea3905a3d49b8737ff42a444c2deb54d80426da80b2fabfd3";
+      name = "qtlottie-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtmultimedia = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtmultimedia-everywhere-src-6.2.0.tar.xz";
-      sha256 = "f12b96e6da2ebfe84105c0cb6e96fbc6bda012de8998ec5c96b58c85dcb40b4f";
-      name = "qtmultimedia-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtmultimedia-everywhere-src-6.2.1.tar.xz";
+      sha256 = "07764ad31d4d4ef679c3ceb861e762d12690b4fa899b3ccec45e5353309a90d0";
+      name = "qtmultimedia-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtnetworkauth = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtnetworkauth-everywhere-src-6.2.0.tar.xz";
-      sha256 = "e71504c8d6ae4cf4d573f1d91ff756f90f441e22b0af12eae2424f7e0c01d450";
-      name = "qtnetworkauth-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtnetworkauth-everywhere-src-6.2.1.tar.xz";
+      sha256 = "8027f85095a9c56d8cada988527454f786a5f8dd4157206db4f21299016d1c9e";
+      name = "qtnetworkauth-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtquick3d = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquick3d-everywhere-src-6.2.0.tar.xz";
-      sha256 = "e8f8163237468e158ace7737d60a0a722209ffda444c57c786fc53db1af851e1";
-      name = "qtquick3d-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtquick3d-everywhere-src-6.2.1.tar.xz";
+      sha256 = "4022ce0e40a5d1c93a9593037a151cf7abe64c91a8b9882d9549f6a3c002a1b2";
+      name = "qtquick3d-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtquicktimeline = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtquicktimeline-everywhere-src-6.2.0.tar.xz";
-      sha256 = "67d644ad12df94e937bac3a1cb8a81a96213ec0102759a86c59ba7834ac90c8c";
-      name = "qtquicktimeline-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtquicktimeline-everywhere-src-6.2.1.tar.xz";
+      sha256 = "55f571ee2adcf7b12473b8df8b9e2e60d3778d8c9055c301d4c11d7c2327de63";
+      name = "qtquicktimeline-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtremoteobjects = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtremoteobjects-everywhere-src-6.2.0.tar.xz";
-      sha256 = "69b2ee333569bab026eaf16e4a552f912c0dc5afbe01e1609ddbb0e78b4593ca";
-      name = "qtremoteobjects-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtremoteobjects-everywhere-src-6.2.1.tar.xz";
+      sha256 = "76681b03bb63e1cafa38a1bfde23c194f232aaff4b010d5f58c065fdcc0b379f";
+      name = "qtremoteobjects-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtscxml = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtscxml-everywhere-src-6.2.0.tar.xz";
-      sha256 = "90d4af011a17f04a003cbd453c7e0720787e6cdacb8dfce7167179c2cd7dc839";
-      name = "qtscxml-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtscxml-everywhere-src-6.2.1.tar.xz";
+      sha256 = "cff613f68af98f4bdc1e40df0b6515b69175e10e83c551a57ee5db4359505767";
+      name = "qtscxml-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtsensors = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtsensors-everywhere-src-6.2.0.tar.xz";
-      sha256 = "1a3ea1253408c91046ae1e775e28b1fe7acfbb7ee18952605379d35bb1e93678";
-      name = "qtsensors-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtsensors-everywhere-src-6.2.1.tar.xz";
+      sha256 = "5f55c972c52848f5c828148fded1b30de32955f7ee04867568c559991214739a";
+      name = "qtsensors-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtserialbus = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtserialbus-everywhere-src-6.2.0.tar.xz";
-      sha256 = "b8cfe2a5b49f8e06c76072021015c107fb35a678d1d28beaba9e629be18aac41";
-      name = "qtserialbus-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtserialbus-everywhere-src-6.2.1.tar.xz";
+      sha256 = "15e7a0a578dc9ed306ff2598edb9822081902ef1a4b52b20f1d2dd6461239f85";
+      name = "qtserialbus-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtserialport = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtserialport-everywhere-src-6.2.0.tar.xz";
-      sha256 = "3fb3c0c37602e6fee8c5e386b61d14f4d7a820cf9e053c6952ad6e860ce05248";
-      name = "qtserialport-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtserialport-everywhere-src-6.2.1.tar.xz";
+      sha256 = "ec77f4c9d6096588f3e735315f873976103479be453985b27f27fe8994e0776a";
+      name = "qtserialport-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtshadertools = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtshadertools-everywhere-src-6.2.0.tar.xz";
-      sha256 = "5f66d43610a3a6739fc360d836a2c045135107c0ecd40eb3ed18ce5f3dd79c42";
-      name = "qtshadertools-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtshadertools-everywhere-src-6.2.1.tar.xz";
+      sha256 = "2c8d38724181b31cd828a56e377775c2d461ee2ea0d6362ebec411c3b288067e";
+      name = "qtshadertools-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtsvg = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtsvg-everywhere-src-6.2.0.tar.xz";
-      sha256 = "af9eabefbb0dcb772f18fae4d2c39bcc23579a5dfff569c35ea7e497591db3d4";
-      name = "qtsvg-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtsvg-everywhere-src-6.2.1.tar.xz";
+      sha256 = "86e27e005c2421052ca90e619c8d13f1bd19c6bf1a7b84dd4e0f7855fc884fd7";
+      name = "qtsvg-everywhere-src-6.2.1.tar.xz";
     };
   };
   qttools = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qttools-everywhere-src-6.2.0.tar.xz";
-      sha256 = "a903d005f8ab39545aed88a13b04f13ddbbe073da7007203a91fb8b42b890057";
-      name = "qttools-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qttools-everywhere-src-6.2.1.tar.xz";
+      sha256 = "5a856d3d3d5fe6e15dc3f1af707a0ef1df2e687850403fc94af635edb9312bfb";
+      name = "qttools-everywhere-src-6.2.1.tar.xz";
     };
   };
   qttranslations = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qttranslations-everywhere-src-6.2.0.tar.xz";
-      sha256 = "5b4ecb1ee35363444f03b1eb10637d79af1d19be5a5cc53657dc0925a78b2240";
-      name = "qttranslations-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qttranslations-everywhere-src-6.2.1.tar.xz";
+      sha256 = "3f680b520da585697fc725697a52c7d2074a6a728f6830366b491a6f8b9183c7";
+      name = "qttranslations-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtvirtualkeyboard = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtvirtualkeyboard-everywhere-src-6.2.0.tar.xz";
-      sha256 = "1055e7fe1dfaecbfd4b69f40ec1135fda1980e6e21adbe757a8a4affbfb9bcee";
-      name = "qtvirtualkeyboard-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtvirtualkeyboard-everywhere-src-6.2.1.tar.xz";
+      sha256 = "61baa6be64b41f3b1e526ed11896f818a50eb50d282906d4464eb8e0fa98f0fe";
+      name = "qtvirtualkeyboard-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtwayland = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwayland-everywhere-src-6.2.0.tar.xz";
-      sha256 = "d6787fce74bde1a3386bcbe43c078c712471bab09f1946c40fc2327232d27d4c";
-      name = "qtwayland-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtwayland-everywhere-src-6.2.1.tar.xz";
+      sha256 = "051e6bd0a6fed988436fd86ad5146a556151f3a51f8bd5c4a31c99845a54efd7";
+      name = "qtwayland-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtwebchannel = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebchannel-everywhere-src-6.2.0.tar.xz";
-      sha256 = "518391ed74b087da3c15058c9c17760204425599ef3ffe61b1b73edc2028c171";
-      name = "qtwebchannel-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtwebchannel-everywhere-src-6.2.1.tar.xz";
+      sha256 = "035ba2e9a0e9de0baddd40f9d50014e6eb5f0b4ec741e9aec1b434e7c9e4e9c9";
+      name = "qtwebchannel-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtwebengine = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebengine-everywhere-src-6.2.0.tar.xz";
-      sha256 = "c6e530a61bea2e7fbb50308a2b4e7fdb4f7c7b61a28797973270acffc020809d";
-      name = "qtwebengine-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtwebengine-everywhere-src-6.2.1.tar.xz";
+      sha256 = "1f933cffb8671c1e71b6b2a4924cb6b3f9878388ae6298ac8d31a76c1ecffbb7";
+      name = "qtwebengine-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtwebsockets = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebsockets-everywhere-src-6.2.0.tar.xz";
-      sha256 = "4278a1aa961f4b9c752db38ee3f5319b56f1033d0e6982eabbba6eaffb14c59f";
-      name = "qtwebsockets-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtwebsockets-everywhere-src-6.2.1.tar.xz";
+      sha256 = "23344e21e96a839697abed7bf7931a8c08a752f08bf25edf240748501aba3816";
+      name = "qtwebsockets-everywhere-src-6.2.1.tar.xz";
     };
   };
   qtwebview = {
-    version = "6.2.0";
+    version = "6.2.1";
     src = fetchurl {
-      url = "${mirror}/official_releases/qt/6.2/6.2.0/submodules/qtwebview-everywhere-src-6.2.0.tar.xz";
-      sha256 = "75fbc1e372d4034361c16571798ac94e8c3ccfbdfbb06dca40b7c2230235708e";
-      name = "qtwebview-everywhere-src-6.2.0.tar.xz";
+      url = "${mirror}/official_releases/qt/6.2/6.2.1/submodules/qtwebview-everywhere-src-6.2.1.tar.xz";
+      sha256 = "9aedbbbcf74ce60f250ae843b625e31f90f84613f6d6e60bcc5d98f2edda4e6a";
+      name = "qtwebview-everywhere-src-6.2.1.tar.xz";
     };
   };
 }
