From: "Alyssa Ross" <hi@alyssa.is>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] lasem: 0.4.4 -> 0.5.1
Date: Thu, 17 Jun 2021 13:31:07 +0000
Message-ID: <127219.patch.fa0a5ddbcc72@nixpkgs.nixlore.dev>
In-Reply-To: <127219@nixpkgs.nixlore.dev>
References: <127219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127219/commits/fa0a5ddbcc729d0befa5d77c909bcf4ed898d718
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/lasem/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/lasem/default.nix b/pkgs/development/libraries/lasem/default.nix
index 9c49429ece45..3bc78c5e0aba 100644
--- a/pkgs/development/libraries/lasem/default.nix
+++ b/pkgs/development/libraries/lasem/default.nix
@@ -3,13 +3,13 @@
 
 stdenv.mkDerivation rec {
   pname = "lasem";
-  version = "0.4.4";
+  version = "0.5.1";
 
   outputs = [ "bin" "out" "dev" "man" "doc" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/${pname}/${lib.versions.majorMinor version}/${pname}-${version}.tar.xz";
-    sha256 = "0fds3fsx84ylsfvf55zp65y8xqjj5n8gbhcsk02vqglivk7izw4v";
+    sha256 = "0hxlcqngznchv71mqjjq0j9pai83jpr7mfvhxh6qljy99fc1kw2i";
   };
 
   nativeBuildInputs = [ pkg-config intltool gobject-introspection ];
