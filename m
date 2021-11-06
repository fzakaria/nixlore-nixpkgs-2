From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] wlogout: add gtk-layer-shell support
Date: Sat, 06 Nov 2021 11:38:19 +0000
Message-ID: <144866.patch.9538bee9b734@nixpkgs.nixlore.dev>
In-Reply-To: <144866@nixpkgs.nixlore.dev>
References: <144866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144866/commits/9538bee9b734895c5f9c3183e68bb2c188fe559e
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

enables transparency via wlogout -p layer-shell
---
 pkgs/tools/wayland/wlogout/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/tools/wayland/wlogout/default.nix b/pkgs/tools/wayland/wlogout/default.nix
index 2625405808cc..d9d442126010 100644
--- a/pkgs/tools/wayland/wlogout/default.nix
+++ b/pkgs/tools/wayland/wlogout/default.nix
@@ -9,6 +9,7 @@
 , libxkbcommon
 , wayland
 , wayland-protocols
+, gtk-layer-shell
 }:
 
 stdenv.mkDerivation rec {
@@ -28,6 +29,7 @@ stdenv.mkDerivation rec {
     libxkbcommon
     wayland
     wayland-protocols
+    gtk-layer-shell
   ];
 
   postPatch = ''
