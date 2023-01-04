From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_023/100]_pango:_1.50.11_=E2=86=92_1.50.12?=
Date: Wed, 04 Jan 2023 17:29:17 +0000
Message-ID: <209067.patch.a22590dceff0@nixpkgs.nixlore.dev>
In-Reply-To: <209067@nixpkgs.nixlore.dev>
References: <209067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209067/commits/a22590dceff041ed8faa50c8339e3fe5aa1c0b3b
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/pango/-/compare/1.50.11...1.50.12

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
(cherry picked from commit 423e7b38f562a97a7c094fa0abe05f9b1ce2dc6b)
---
 pkgs/development/libraries/pango/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/pango/default.nix b/pkgs/development/libraries/pango/default.nix
index 3beeaa67321e..e6d9a6d7b89d 100644
--- a/pkgs/development/libraries/pango/default.nix
+++ b/pkgs/development/libraries/pango/default.nix
@@ -22,13 +22,13 @@
 
 stdenv.mkDerivation rec {
   pname = "pango";
-  version = "1.50.11";
+  version = "1.50.12";
 
   outputs = [ "bin" "out" "dev" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "iAD4Etie5hOIGIcDID86eHiWPCL4aVqvH6ChoUKNF64=";
+    sha256 = "yu+W0nu+eSpr6ScnxzRo2DKxPaV8gHHvebnfae4Fj+M=";
   };
 
   depsBuildBuild = [
