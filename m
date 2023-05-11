From: "Jana Marie" <janamarie@janamarie.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] segger-ozone: 3.22a -> 3.28e Updated version to include more MCUs, old version has some broken functions within Ozone
Date: Thu, 11 May 2023 23:19:56 +0000
Message-ID: <231374.patch.d7aca1510186@nixpkgs.nixlore.dev>
In-Reply-To: <231374@nixpkgs.nixlore.dev>
References: <231374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231374/commits/d7aca15101866674a642bbf29a2e926b7ec4f5d2
X-GitHub-Login: Jana-Marie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/segger-ozone/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/segger-ozone/default.nix b/pkgs/development/tools/misc/segger-ozone/default.nix
index e5d3ec0ff3f3..9e048df45767 100644
--- a/pkgs/development/tools/misc/segger-ozone/default.nix
+++ b/pkgs/development/tools/misc/segger-ozone/default.nix
@@ -16,11 +16,11 @@
 
 stdenv.mkDerivation rec {
   pname = "segger-ozone";
-  version = "3.22a";
+  version = "3.28e";
 
   src = fetchurl {
     url = "https://www.segger.com/downloads/jlink/Ozone_Linux_V${(lib.replaceStrings ["."] [""] version)}_x86_64.tgz";
-    sha256 = "0v1r8qvp1w2f3yip9fys004pa0smlmq69p7w77lfvghs1rmg1649";
+    sha256 = "BfmKBAKyTA0V31zkwFLrbT0Xob221KfHa6v0VxKFsSI=";
   };
 
   rpath = lib.makeLibraryPath [
