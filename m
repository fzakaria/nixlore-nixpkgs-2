From: "Jan Tojnar" <jtojnar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/5]_libadwaita:_1.1.4_=E2=86=92_1.2.0?=
Date: Tue, 27 Sep 2022 00:39:58 +0000
Message-ID: <193125.patch.c4a010e7bbde@nixpkgs.nixlore.dev>
In-Reply-To: <193125@nixpkgs.nixlore.dev>
References: <193125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193125/commits/c4a010e7bbde37dbd43a0cfa006bf61914fcd040
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://blogs.gnome.org/alexm/2022/09/15/libadwaita-1-2/

https://gitlab.gnome.org/GNOME/libadwaita/-/compare/1.1.4...1.2.alpha
https://gitlab.gnome.org/GNOME/libadwaita/-/compare/1.2.alpha...1.2.beta
https://gitlab.gnome.org/GNOME/libadwaita/-/compare/1.2.beta...1.2.rc
https://gitlab.gnome.org/GNOME/libadwaita/-/compare/1.2.rc...1.2.0

Changelog-Reviewed-By: Jan Tojnar <jtojnar@gmail.com>
---
 pkgs/development/libraries/libadwaita/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index a9185f0b4fec..0d9678e038d0 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -20,7 +20,7 @@
 
 stdenv.mkDerivation rec {
   pname = "libadwaita";
-  version = "1.1.4";
+  version = "1.2.0";
 
   outputs = [ "out" "dev" "devdoc" ];
   outputBin = "devdoc"; # demo app
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
     owner = "GNOME";
     repo = "libadwaita";
     rev = version;
-    hash = "sha256-xxnLgPKPOND/ITvDC6SOD2GlkzlIX3BzBbt6p2AEjgY=";
+    hash = "sha256-3lH7Vi9M8k+GSrCpvruRpLrIpMoOakKbcJlaAc/FK+U=";
   };
 
   nativeBuildInputs = [
