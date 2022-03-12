From: "linsui" <linsui555@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] file-roller: 3.40.0 -> 3.41.90
Date: Sat, 12 Mar 2022 10:44:23 +0000
Message-ID: <163814.patch.6dd239779c0c@nixpkgs.nixlore.dev>
In-Reply-To: <163814@nixpkgs.nixlore.dev>
References: <163814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163814/commits/6dd239779c0c9178dd3f35cf5b081d2cdf20d16c
X-GitHub-Login: linsui
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/apps/file-roller/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/apps/file-roller/default.nix b/pkgs/desktops/gnome/apps/file-roller/default.nix
index c4c489dae08e..ec0a2a633f23 100644
--- a/pkgs/desktops/gnome/apps/file-roller/default.nix
+++ b/pkgs/desktops/gnome/apps/file-roller/default.nix
@@ -19,6 +19,7 @@
 , gtk3
 , json-glib
 , libarchive
+, libhandy
 , libnotify
 , nautilus
 , pantheon
@@ -28,11 +29,11 @@
 
 stdenv.mkDerivation rec {
   pname = "file-roller";
-  version = "3.40.0";
+  version = "3.41.90";
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "039w1dcpa5ypmv6sm634alk9vbcdkyvy595vkh5gn032jsiqca2a";
+    sha256 = "sha256-Bi5rSO1re8o9ONAoY9apsBP0zNNbpvvjXFaYeQDf7Ok=";
   };
 
   patches = lib.optionals withPantheon [
@@ -67,6 +68,7 @@ stdenv.mkDerivation rec {
     gtk3
     json-glib
     libarchive
+    libhandy
     libnotify
     nautilus
   ] ++ lib.optionals withPantheon [
