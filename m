From: =?utf-8?q?J=C3=B6rg_Thalheim?= <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/programs/hyprland.nix
Date: Fri, 17 Mar 2023 22:06:08 +0000
Message-ID: <221730.patch.e6e8c6a2d566@nixpkgs.nixlore.dev>
In-Reply-To: <221730@nixpkgs.nixlore.dev>
References: <221730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221730/commits/e6e8c6a2d566efffe01c6bbf814b0207fd53c98f
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/hyprland.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/nixos/modules/programs/hyprland.nix b/nixos/modules/programs/hyprland.nix
index 680411ca2f4c..b14f1f77fcf8 100644
--- a/nixos/modules/programs/hyprland.nix
+++ b/nixos/modules/programs/hyprland.nix
@@ -60,9 +60,6 @@ in
     environment = {
       systemPackages = [ cfg.package ];
 
-      sessionVariables = {
-        NIXOS_OZONE_WL = mkDefault "1";
-      };
     };
 
     fonts.enableDefaultFonts = mkDefault true;
