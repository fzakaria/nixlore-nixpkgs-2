From: "Benjamin Staffin" <benley@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] input-fonts: 2019-11-25 -> 2020-07-24
Date: Fri, 31 Jul 2020 06:27:55 +0000
Message-ID: <94293.patch.42a5bf6a9abc@nixpkgs.nixlore.dev>
In-Reply-To: <94293@nixpkgs.nixlore.dev>
References: <94293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94293/commits/42a5bf6a9abc50795d160fb3cfe44f78d9b3a69b
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/fonts/input-fonts/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/fonts/input-fonts/default.nix b/pkgs/data/fonts/input-fonts/default.nix
index 2db7e259a352..5eeff565c58c 100644
--- a/pkgs/data/fonts/input-fonts/default.nix
+++ b/pkgs/data/fonts/input-fonts/default.nix
@@ -2,12 +2,12 @@
 
 stdenv.mkDerivation {
   pname = "input-fonts";
-  version = "2019-11-25"; # date of the download and checksum
+  version = "2020-07-24"; # date of the download and checksum
 
   src = requireFile {
     name = "Input-Font.zip";
     url = "https://input.fontbureau.com/download/";
-    sha256 = "10rax2a7vzidcs7kyfg5lv5bwp9i7kvjpdcsd10p0517syijkp3b";
+    sha256 = "1wacfy12ykgx33dvggcbivji6671vl5qnp4m8kpjipydffzaxqdr";
   };
 
   nativeBuildInputs = [ unzip ];
@@ -25,7 +25,7 @@ stdenv.mkDerivation {
 
   outputHashAlgo = "sha256";
   outputHashMode = "recursive";
-  outputHash = "15sdhqqqd4jgk80fw7ncx49avi9cxbdgyrvnrfya0066x4q4r6lv";
+  outputHash = "1dda1dw2p56v1yp2qdzq38y1nksxgvcss48n5gp019imxjkrkg94";
 
   meta = with stdenv.lib; {
     description = "Fonts for Code, from Font Bureau";
