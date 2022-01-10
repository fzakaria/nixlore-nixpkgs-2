From: "Max Hausch" <github@hausch.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] inkscape: Remove networkmanager as an inkscape dependency
Date: Mon, 10 Jan 2022 14:11:22 +0000
Message-ID: <154286.patch.a3d54a465d1c@nixpkgs.nixlore.dev>
In-Reply-To: <154286@nixpkgs.nixlore.dev>
References: <154286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154286/commits/a3d54a465d1c27caee33233aa7c927cb44b8eccd
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/graphics/inkscape/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/applications/graphics/inkscape/default.nix b/pkgs/applications/graphics/inkscape/default.nix
index 338731661190..b93a0fcaff84 100644
--- a/pkgs/applications/graphics/inkscape/default.nix
+++ b/pkgs/applications/graphics/inkscape/default.nix
@@ -9,7 +9,6 @@
 , gettext
 , ghostscript
 , glib
-, glib-networking
 , glibmm
 , gsl
 , gspell
@@ -118,7 +117,6 @@ stdenv.mkDerivation rec {
     boost
     gettext
     glib
-    glib-networking
     glibmm
     gsl
     gtkmm3
