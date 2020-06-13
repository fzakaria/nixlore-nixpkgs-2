From: "Sebastian Krohn" <seb@ds.ag>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stm32cubemx: 5.3.0 -> 5.6.1
Date: Sat, 13 Jun 2020 20:16:15 +0000
Message-ID: <90254.patch.d8e4eeab640c@nixpkgs.nixlore.dev>
In-Reply-To: <90254@nixpkgs.nixlore.dev>
References: <90254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90254/commits/d8e4eeab640c599ac4477d7023d43ab9fe23f705
X-GitHub-Login: dramaturg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/stm32cubemx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/tools/misc/stm32cubemx/default.nix b/pkgs/development/tools/misc/stm32cubemx/default.nix
index 53336ab417cd..36ecab975ff0 100644
--- a/pkgs/development/tools/misc/stm32cubemx/default.nix
+++ b/pkgs/development/tools/misc/stm32cubemx/default.nix
@@ -1,7 +1,7 @@
 { stdenv, requireFile, makeDesktopItem, libicns, imagemagick, zstd, jre }:
 
 let
-  version = "5.3.0";
+  version = "5.6.1";
   desktopItem = makeDesktopItem {
     name = "stm32CubeMX";
     exec = "stm32cubemx";
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
 
       Notice: The setup will quit with an error about /bin/chmod
     '';
-    sha256 = "1r5k5wmsvw1w2nfs3nb4gc6pb3j0x6bqljn9jzc4r8y5bxc34rr8";
+    sha256 = "14m2nanywng1kp7q9ax413ml3zz0x5n33cnp9nd256j0jh0rc080";
   };
 
   nativeBuildInputs = [ libicns imagemagick zstd ];
