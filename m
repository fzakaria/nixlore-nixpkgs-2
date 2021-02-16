From: "Daniel KT" <dan@distrosync.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] burpsuite: 2020.1 -> 2021.2.1
Date: Tue, 16 Feb 2021 21:05:03 +0000
Message-ID: <113340.patch.b64b4c9d76e3@nixpkgs.nixlore.dev>
In-Reply-To: <113340@nixpkgs.nixlore.dev>
References: <113340@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113340/commits/b64b4c9d76e33e8b8f50acf088986c4fbfff73a8
X-GitHub-Login: tshaynik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/burpsuite/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/networking/burpsuite/default.nix b/pkgs/tools/networking/burpsuite/default.nix
index 55bd59100545..2dccaa81195d 100644
--- a/pkgs/tools/networking/burpsuite/default.nix
+++ b/pkgs/tools/networking/burpsuite/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation rec {
   pname = "burpsuite";
-  version = "2020.12.1";
+  version = "2021.2.1";
 
   src = fetchurl {
     name = "burpsuite.jar";
-    url = "https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar";
-    sha256 = "AcoPyVXUf2YGfX2/GbtGZeQ4P7zSsYFb9L57trXive0=";
+    url = "https://web.archive.org/web/https://portswigger.net/Burp/Releases/Download?productId=100&version=${version}&type=Jar";
+    sha256 = "0x6x8jq33144wi5x3cf1887hhbmcvgx29n82l114n5f1kirkavxn";
   };
 
   dontUnpack = true;
@@ -40,7 +40,7 @@ stdenv.mkDerivation rec {
     downloadPage = "https://portswigger.net/burp/freedownload";
     license = licenses.unfree;
     platforms = jdk11.meta.platforms;
-    hydraPlatforms = [];
+    hydraPlatforms = [ ];
     maintainers = with maintainers; [ bennofs ];
   };
 }
