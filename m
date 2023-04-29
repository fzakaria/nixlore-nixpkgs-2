From: "Bobby Rong" <rjl931189261@126.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] gnome.mutter43: Explicitly add wayland
Date: Sat, 29 Apr 2023 03:15:20 +0000
Message-ID: <228836.patch.bc8596896d19@nixpkgs.nixlore.dev>
In-Reply-To: <228836@nixpkgs.nixlore.dev>
References: <228836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228836/commits/bc8596896d19b29789a07c27d418ea5f6dd755ad
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Mutter directly depends on e.g. wayland-server for years.
---
 pkgs/desktops/gnome/core/mutter/43/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/desktops/gnome/core/mutter/43/default.nix b/pkgs/desktops/gnome/core/mutter/43/default.nix
index 5953d00de45f..c68b0dc895a2 100644
--- a/pkgs/desktops/gnome/core/mutter/43/default.nix
+++ b/pkgs/desktops/gnome/core/mutter/43/default.nix
@@ -45,6 +45,7 @@
 , libcap_ng
 , egl-wayland
 , graphene
+, wayland
 , wayland-protocols
 }:
 
@@ -137,6 +138,7 @@ stdenv.mkDerivation (finalAttrs: {
     libsysprof-capture
     xkeyboard_config
     xwayland
+    wayland
     wayland-protocols
   ];
 
