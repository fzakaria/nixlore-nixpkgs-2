From: "Evan Stoll" <evanjsx@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/13] polychromatic: use webkitgtk instead of webkit (package-list-no-aliases)
Date: Wed, 08 Jun 2022 17:51:59 +0000
Message-ID: <176932.patch.6c05cf631b01@nixpkgs.nixlore.dev>
In-Reply-To: <176932@nixpkgs.nixlore.dev>
References: <176932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176932/commits/6c05cf631b0187c691172143ae44f827908265de
X-GitHub-Login: evanjs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/misc/polychromatic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/polychromatic/default.nix b/pkgs/applications/misc/polychromatic/default.nix
index a91d958e3212..ce79cd1d8a5b 100644
--- a/pkgs/applications/misc/polychromatic/default.nix
+++ b/pkgs/applications/misc/polychromatic/default.nix
@@ -21,8 +21,8 @@
 , gdk-pixbuf
 , imagemagick
 , desktop-file-utils
-, webkit
 , ninja
+, webkitgtk
 , meson
 , sass
 , sassc
@@ -68,7 +68,7 @@
       desktop-file-utils
       gobject-introspection
       wrapGAppsHook
-      webkit
+      webkitgtk
       gnome3.librsvg
       sass
       sassc
