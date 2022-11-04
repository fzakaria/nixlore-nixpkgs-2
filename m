From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/23] installation-cd-graphical-base.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:37 +0000
Message-ID: <199494.patch.2ac28034e868@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/2ac28034e868ef6b3b4109c779ca7f7f0bc4a029
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../modules/installer/cd-dvd/installation-cd-graphical-base.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
index 4a00c52916f6..cb9383aa134c 100644
--- a/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
+++ b/nixos/modules/installer/cd-dvd/installation-cd-graphical-base.nix
@@ -25,7 +25,7 @@ with lib;
   services.xserver.enable = true;
 
   # Provide networkmanager for easy wireless configuration.
-  networking.networkmanager.enable = true;
+  services.networkmanager.enable = true;
   networking.wireless.enable = mkImageMediaOverride false;
 
   # KDE complains if power management is disabled (to be precise, if
