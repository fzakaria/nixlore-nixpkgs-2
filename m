From: =?utf-8?q?Jos=C3=A9_Romildo?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/4] numix-icon-theme: reformat nix expression
Date: Tue, 16 Aug 2022 17:31:48 +0000
Message-ID: <187004.patch.bcf1aa7bcc96@nixpkgs.nixlore.dev>
In-Reply-To: <187004@nixpkgs.nixlore.dev>
References: <187004@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187004/commits/bcf1aa7bcc96e99772cd930957cf54dedf57caf3
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/data/icons/numix-icon-theme/default.nix | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/pkgs/data/icons/numix-icon-theme/default.nix b/pkgs/data/icons/numix-icon-theme/default.nix
index 576fa405e06f..e385e5f8efa4 100644
--- a/pkgs/data/icons/numix-icon-theme/default.nix
+++ b/pkgs/data/icons/numix-icon-theme/default.nix
@@ -1,4 +1,10 @@
-{ lib, stdenvNoCC, fetchFromGitHub, gtk3, gnome-icon-theme, hicolor-icon-theme }:
+{ lib
+, stdenvNoCC
+, fetchFromGitHub
+, gtk3
+, gnome-icon-theme
+, hicolor-icon-theme
+}:
 
 stdenvNoCC.mkDerivation rec {
   pname = "numix-icon-theme";
@@ -11,9 +17,14 @@ stdenvNoCC.mkDerivation rec {
     sha256 = "sha256-wyVvXifdbKR2aiBMrki8y/H0khH4eFD1RHVSC+jAT28=";
   };
 
-  nativeBuildInputs = [ gtk3 ];
+  nativeBuildInputs = [
+    gtk3
+  ];
 
-  propagatedBuildInputs = [ gnome-icon-theme hicolor-icon-theme ];
+  propagatedBuildInputs = [
+    gnome-icon-theme
+    hicolor-icon-theme
+  ];
 
   dontDropIconThemeCache = true;
 
