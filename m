From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_047/100]_evolution-data-server:_3.45.2_=E2=86=92_3.45.3?=
Date: Sat, 23 Jul 2022 17:38:44 +0000
Message-ID: <182618.patch.6a0555be7b77@nixpkgs.nixlore.dev>
In-Reply-To: <182618@nixpkgs.nixlore.dev>
References: <182618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182618/commits/6a0555be7b77f8e4ee45c6321e7695e7df4c71dc
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/evolution-data-server/-/compare/3.45.2...3.45.3

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
Co-Authored-By: Bobby Rong <rjl931189261@126.com>
---
 pkgs/desktops/gnome/core/evolution-data-server/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/desktops/gnome/core/evolution-data-server/default.nix b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
index 76dc7b79826b..a21a4bbcf2f7 100644
--- a/pkgs/desktops/gnome/core/evolution-data-server/default.nix
+++ b/pkgs/desktops/gnome/core/evolution-data-server/default.nix
@@ -18,7 +18,6 @@
 , sqlite
 , tzdata
 , libcanberra-gtk3
-, gcr_4
 , p11-kit
 , db
 , nspr
@@ -51,13 +50,13 @@
 
 stdenv.mkDerivation rec {
   pname = "evolution-data-server";
-  version = "3.45.2";
+  version = "3.45.3";
 
   outputs = [ "out" "dev" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/evolution-data-server/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "bBMkIoUAYzvgBz/67Z4ZNWFr8mghFbJVcc6aBJw6s6k=";
+    sha256 = "6uANOdV01l0EnJat8e4wMIeLLzMKZxNqstFVfM5KT/4=";
   };
 
   patches = [
@@ -89,7 +88,6 @@ stdenv.mkDerivation rec {
     glib
     libsoup_3
     gnome-online-accounts
-    gcr_4
     p11-kit
     libgweather
     libaccounts-glib
