From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/26] gnome.gnome-font-viewer: fix cross
Date: Sat, 30 Jul 2022 18:58:14 +0000
Message-ID: <184023.patch.46d5fdec6de2@nixpkgs.nixlore.dev>
In-Reply-To: <184023@nixpkgs.nixlore.dev>
References: <184023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184023/commits/46d5fdec6de2937c5735c712eecdad32d30c09ec
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome/core/gnome-font-viewer/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix b/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
index 397f0b9838f1..ae211f6acc17 100644
--- a/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
+++ b/pkgs/desktops/gnome/core/gnome-font-viewer/default.nix
@@ -33,11 +33,11 @@ stdenv.mkDerivation rec {
     gettext
     wrapGAppsHook4
     libxml2
+    glib
   ];
 
   buildInputs = [
     gtk4
-    glib
     gnome-desktop
     harfbuzz
     libadwaita
