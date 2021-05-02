From: =?utf-8?q?Robert_Sch=C3=BCtz?= <dev@schuetz-co.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] fixup! libadwaita: init at unstable-2021-05-01
Date: Sun, 02 May 2021 22:48:28 +0000
Message-ID: <121542.patch.b2617ab4b65a@nixpkgs.nixlore.dev>
In-Reply-To: <121542@nixpkgs.nixlore.dev>
References: <121542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121542/commits/b2617ab4b65a372b5d63aca4c5e835bb70fa04cf
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libadwaita/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libadwaita/default.nix b/pkgs/development/libraries/libadwaita/default.nix
index 92ea70768215..486326f15f86 100644
--- a/pkgs/development/libraries/libadwaita/default.nix
+++ b/pkgs/development/libraries/libadwaita/default.nix
@@ -1,7 +1,7 @@
 { lib
 , stdenv
 , fetchFromGitLab
-, docbook_xsl
+, docbook-xsl-nons
 , gtk-doc
 , meson
 , ninja
@@ -18,7 +18,7 @@ stdenv.mkDerivation rec {
   version = "unstable-2021-05-01";
 
   outputs = [ "out" "dev" "devdoc" ];
-  outputBin = [ "dev" ];
+  outputBin = "dev";
 
   src = fetchFromGitLab {
     domain = "gitlab.gnome.org";
@@ -29,7 +29,7 @@ stdenv.mkDerivation rec {
   };
 
   nativeBuildInputs = [
-    docbook_xsl
+    docbook-xsl-nons
     gtk-doc
     meson
     ninja
