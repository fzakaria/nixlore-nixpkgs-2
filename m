From: "xrelkd" <46590321+xrelkd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/16] libime: 1.0.13 -> unstable-2022-07-11
Date: Tue, 05 Jul 2022 14:33:13 +0000
Message-ID: <180244.patch.d5cf5f7c3309@nixpkgs.nixlore.dev>
In-Reply-To: <180244@nixpkgs.nixlore.dev>
References: <180244@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180244/commits/d5cf5f7c3309c12e0c8de8ce9a16d751768f5e01
X-GitHub-Login: xrelkd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libime/default.nix | 18 +++++++++---------
 1 file changed, 9 insertions(+), 9 deletions(-)

diff --git a/pkgs/development/libraries/libime/default.nix b/pkgs/development/libraries/libime/default.nix
index b06bd5c23284..85d5c30691c1 100644
--- a/pkgs/development/libraries/libime/default.nix
+++ b/pkgs/development/libraries/libime/default.nix
@@ -13,26 +13,26 @@ let
     url = "https://download.fcitx-im.org/data/table.tar.gz";
     sha256 = "1dw7mgbaidv3vqy0sh8dbfv8631d2zwv5mlb7npf69a1f8y0b5k1";
   };
-  arpaVer = "20140820";
+  arpaVer = "20220630";
   arpa = fetchurl {
-    url = "https://download.fcitx-im.org/data/lm_sc.3gm.arpa-${arpaVer}.tar.bz2";
-    sha256 = "0bqy3l7mif0yygjrcm65qallszgn17mvgyxhvz7a54zaamyan6vm";
+    url = "https://download.fcitx-im.org/data/lm_sc.arpa-${arpaVer}.tar.xz";
+    sha256 = "sha256-jTsPqPoWuT0NRZDwLaBAKcJxNktZJcHJAoRcN0oqAL8=";
   };
-  dictVer = "20211021";
+  dictVer = "20220706";
   dict = fetchurl {
-    url = "https://download.fcitx-im.org/data/dict.utf8-${dictVer}.tar.xz";
-    sha256 = "sha256-MAWX5vf3n3iEgP1mXeige/6QInBItafjn0D0OmKpgd8=";
+    url = "https://download.fcitx-im.org/data/dict-${dictVer}.tar.xz";
+    sha256 = "sha256-vNeR//eDr7QMHI6S2z+Dc0+Lk8nGriwV4eqHeLkHB3k=";
   };
 in
 stdenv.mkDerivation rec {
   pname = "libime";
-  version = "1.0.13";
+  version = "unstable-2022-07-11";
 
   src = fetchFromGitHub {
     owner = "fcitx";
     repo = "libime";
-    rev = version;
-    sha256 = "sha256-hs+iU96NhGDJY9V9/fxUh5SsJexABqKzrdqOcHi8G/E=";
+    rev = "1adb14eb0617ef0eb0f07ad99684f43ca8a4395c";
+    sha256 = "sha256-UldswsnkMuJh2G/EdsFl4CS7Y2RSRAb1hYeWUA2MHPw=";
     fetchSubmodules = true;
   };
 
