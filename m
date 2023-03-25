From: "Lin Jian" <me@linj.tech>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_2/2]_gnome.gnome-shell:_43.3_=E2=86=92_43.4?=
Date: Sat, 25 Mar 2023 17:21:01 +0000
Message-ID: <223106.patch.d27ac4e698f0@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106/commits/d27ac4e698f0c342dc9829bbea44f9efcc26c488
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/gnome-shell/-/compare/43.3...43.4
---
 pkgs/desktops/gnome/core/gnome-shell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome/core/gnome-shell/default.nix b/pkgs/desktops/gnome/core/gnome-shell/default.nix
index 86a63876c670..f9f83db80fb7 100644
--- a/pkgs/desktops/gnome/core/gnome-shell/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-shell/default.nix
@@ -67,13 +67,13 @@ let
 in
 stdenv.mkDerivation rec {
   pname = "gnome-shell";
-  version = "43.3";
+  version = "43.4";
 
   outputs = [ "out" "devdoc" ];
 
   src = fetchurl {
     url = "mirror://gnome/sources/gnome-shell/${lib.versions.major version}/${pname}-${version}.tar.xz";
-    sha256 = "Sf+NBfVfpPHCLwXQOFhSzrQpprY4DBuoRh5ipG1MBx4=";
+    sha256 = "+1cQgLVcbYATwq6QByudao3P7G0awiSq7aq8M0gKxuc=";
   };
 
   patches = [
