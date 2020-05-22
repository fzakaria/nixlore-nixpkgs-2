From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 13/18] lvm2: 2.03.01 -> 2.03.09
Date: Fri, 22 May 2020 01:37:05 +0000
Message-ID: <88565.patch.50c480193adc@nixpkgs.nixlore.dev>
In-Reply-To: <88565@nixpkgs.nixlore.dev>
References: <88565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/88565/commits/50c480193adcd30949ebdf72d049b3fd2fbfa51e
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/lvm2/default.nix | 10 +++-------
 1 file changed, 3 insertions(+), 7 deletions(-)

diff --git a/pkgs/os-specific/linux/lvm2/default.nix b/pkgs/os-specific/linux/lvm2/default.nix
index d2347c9b8211..d7ba36315d92 100644
--- a/pkgs/os-specific/linux/lvm2/default.nix
+++ b/pkgs/os-specific/linux/lvm2/default.nix
@@ -10,17 +10,13 @@
 , udev ? null
 }:
 
-let
-  version = "2.03.01";
-in
-
-stdenv.mkDerivation {
+stdenv.mkDerivation rec {
   pname = "lvm2";
-  inherit version;
+  version = "2.03.09";
 
   src = fetchurl {
     url = "https://mirrors.kernel.org/sourceware/lvm2/LVM2.${version}.tgz";
-    sha256 = "02sk6p8w3f6fpm1mrsisqfc0jnah4pzimyhm0f7c0phrfjq5hkj2";
+    sha256 = "0xdr9qbqw6kja267wmx6ajnfv1nhw056gpxx9v2qmfh3bj6qnfn0";
   };
 
   nativeBuildInputs = [ pkgconfig ];
