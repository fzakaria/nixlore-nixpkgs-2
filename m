From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/25] mate.eom: 1.24.0 -> 1.24.1
Date: Sat, 26 Sep 2020 14:51:35 +0000
Message-ID: <98867.patch.d331dd80d0b8@nixpkgs.nixlore.dev>
In-Reply-To: <98867@nixpkgs.nixlore.dev>
References: <98867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98867/commits/d331dd80d0b8831654d6e945a96fc23538a4f1ac
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 70934c68214aabf730f584be2fdc990086a3a32f)
---
 pkgs/desktops/mate/eom/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/mate/eom/default.nix b/pkgs/desktops/mate/eom/default.nix
index d7c546040895..2824fba2dfeb 100644
--- a/pkgs/desktops/mate/eom/default.nix
+++ b/pkgs/desktops/mate/eom/default.nix
@@ -2,11 +2,11 @@
 
 stdenv.mkDerivation rec {
   pname = "eom";
-  version = "1.24.0";
+  version = "1.24.1";
 
   src = fetchurl {
     url = "https://pub.mate-desktop.org/releases/${stdenv.lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0zzximp2534bky0vac219alafblw6m0lis0gncq92017s6c1mb77";
+    sha256 = "0dralsc0dvs0l38cysdhx6kiaiqlb8qi6g9xz2cm6mjqyq3d3f9f";
   };
 
   nativeBuildInputs = [
