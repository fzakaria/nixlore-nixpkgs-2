From: "Adam Joseph" <adam@westernsemico.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sway: remove extraneous parameter introduced in #192197
Date: Fri, 27 Jan 2023 02:20:02 +0000
Message-ID: <212876.patch.e0834cce4767@nixpkgs.nixlore.dev>
In-Reply-To: <212876@nixpkgs.nixlore.dev>
References: <212876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/212876/commits/e0834cce47673e04e2c4946b6428d57cabaff7cf
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/sway/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/sway/default.nix b/pkgs/applications/window-managers/sway/default.nix
index 6cfc55240222..e63686c4b675 100644
--- a/pkgs/applications/window-managers/sway/default.nix
+++ b/pkgs/applications/window-managers/sway/default.nix
@@ -7,7 +7,7 @@
 # Used by the NixOS module:
 , isNixOS ? false
 , enableXWayland ? true, xorg
-, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd, systemd
+, systemdSupport ? lib.meta.availableOn stdenv.hostPlatform systemd,
 , dbusSupport ? true
 , dbus
 , trayEnabled ? systemdSupport && dbusSupport
