From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_013/100]_gnome-builder:_3.38.2_=E2=86=92_3.40.0?=
Date: Tue, 06 Apr 2021 20:24:58 +0000
Message-ID: <118688.patch.690feae79bc6@nixpkgs.nixlore.dev>
In-Reply-To: <118688@nixpkgs.nixlore.dev>
References: <118688@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118688/commits/690feae79bc631499621b5bb56f85a3d2fb18255
X-GitHub-Login: tenaf0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/editors/gnome-builder/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/editors/gnome-builder/default.nix b/pkgs/applications/editors/gnome-builder/default.nix
index da7b70cecd2a..6fa7a2a990ad 100644
--- a/pkgs/applications/editors/gnome-builder/default.nix
+++ b/pkgs/applications/editors/gnome-builder/default.nix
@@ -39,11 +39,11 @@
 
 stdenv.mkDerivation rec {
   pname = "gnome-builder";
-  version = "3.38.2";
+  version = "3.40.0";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "jFNco64yoZC1TZbTIHGVf+wBYYQHo2JRiMZFHngzYTs=";
+    sha256 = "0yg2kclfalva66lkrsjiczy8hd5za6bhrcpyirlbqwrbc8pc8548";
   };
 
   nativeBuildInputs = [
