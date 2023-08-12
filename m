From: "Mihai Fufezan" <fufexan@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hyprland: fix wrong patch location
Date: Sat, 12 Aug 2023 18:45:15 +0000
Message-ID: <248756.patch.101b2b4eb7fa@nixpkgs.nixlore.dev>
In-Reply-To: <248756@nixpkgs.nixlore.dev>
References: <248756@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248756/commits/101b2b4eb7faef77cdd523ad2d167f79f3621e05
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
index 7b44e9cf5212..bd9232e32c07 100644
--- a/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
+++ b/pkgs/applications/window-managers/hyprwm/hyprland/wlroots.nix
@@ -54,7 +54,7 @@ wlroots.overrideAttrs
     patches =
       (old.patches or [ ])
       ++ (lib.optionals enableNvidiaPatches [
-        "${hyprland.src}/nix/patches/nvidia.patch"
+        "${hyprland.src}/nix/patches/wlroots-nvidia.patch"
       ]);
 
     postPatch =
