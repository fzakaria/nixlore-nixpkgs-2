From: "Artturin" <Artturin@artturin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/26] gnome-desktop: fix cross
Date: Sat, 30 Jul 2022 18:58:00 +0000
Message-ID: <184023.patch.be2f39c850f1@nixpkgs.nixlore.dev>
In-Reply-To: <184023@nixpkgs.nixlore.dev>
References: <184023@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184023/commits/be2f39c850f13de05f4cf64c76eb641215bba538
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/gnome-desktop/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/libraries/gnome-desktop/default.nix b/pkgs/development/libraries/gnome-desktop/default.nix
index 157d7fa84040..8d0d7fc1a481 100644
--- a/pkgs/development/libraries/gnome-desktop/default.nix
+++ b/pkgs/development/libraries/gnome-desktop/default.nix
@@ -68,6 +68,7 @@ stdenv.mkDerivation rec {
     bubblewrap
     wayland
     libseccomp
+    gobject-introspection
     systemd
   ];
 
