From: "Adam Joseph" <54836058+a-m-joseph@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Update pkgs/applications/window-managers/sway/default.nix
Date: Sat, 19 Feb 2022 23:15:52 +0000
Message-ID: <160972.patch.c56dcc40f745@nixpkgs.nixlore.dev>
In-Reply-To: <160972@nixpkgs.nixlore.dev>
References: <160972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/160972/commits/c56dcc40f74598d7f5a5c30fe5a18623f9ab4d11
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Artturi <Artturin@artturin.com>
---
 pkgs/applications/window-managers/sway/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index c69c9b6e3a52..e381c92ab616 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -10,6 +10,7 @@
 , enableXWayland ? true
 , systemdSupport ? stdenv.isLinux
 , dbusSupport ? true
+, dbus
 , trayEnabled ? dbusSupport
 }:
 
