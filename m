From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprpicker: Fix eval with aliases disabled
Date: Mon, 20 Mar 2023 17:15:58 +0000
Message-ID: <222225.patch.0112d0bdfa02@nixpkgs.nixlore.dev>
In-Reply-To: <222225@nixpkgs.nixlore.dev>
References: <222225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222225/commits/0112d0bdfa02c635c341cb09264648ef8a935700
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

utillinux -> util-linux, aliased 2020-11-24
---
 .../window-managers/hyprwm/hyprpicker/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
index 176b0de54e0b..dcc6ea9c1cf3 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprpicker/default.nix
@@ -13,7 +13,7 @@
 , libthai
 , pango
 , pcre
-, utillinux
+, util-linux
 , wayland
 , wayland-protocols
 , wayland-scanner
@@ -55,7 +55,7 @@ stdenv.mkDerivation {
     wayland-scanner
     wlroots
     libXdmcp
-    utillinux
+    util-linux
   ];
 
   configurePhase = ''
