From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/2]_gnome.mutter42:_42.7_=E2=86=92_42.9?=
Date: Tue, 21 Mar 2023 16:05:07 +0000
Message-ID: <222374.patch.ef2e976a35a6@nixpkgs.nixlore.dev>
In-Reply-To: <222374@nixpkgs.nixlore.dev>
References: <222374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222374/commits/ef2e976a35a6db8bd7953bacd7918ba6badf09ea
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/compare/42.7...42.9
---
 pkgs/desktops/gnome/core/mutter/42/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/mutter/42/default.nix b/pkgs/desktops/gnome/core/mutter/42/default.nix
index 3ee9f155df4f..e10013eaa61b 100644
--- a/pkgs/desktops/gnome/core/mutter/42/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/42/default.nix
@@ -49,13 +49,13 @@
 
 let self = stdenv.mkDerivation rec {
   pname = "mutter";
-  version = "42.7";
+  version = "42.9";
 
   outputs = [ "out" "dev" "man" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/mutter/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "OwmmsHDRMHwD2EMorIS0+m1jmfk4MEo4wpTxso3yipM=";
+    sha256 = "0IDlLyxH+/3wMkixE1TQObSqRT8ZlyiLMK+EHW3O5sM=";
   };
 
   patches = [
