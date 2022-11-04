From: "AndersonTorres" <torres.anderson.85@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/23] pantheon.nix: rename networking.networkmanager to services.networkmanager
Date: Fri, 04 Nov 2022 09:57:48 +0000
Message-ID: <199494.patch.7b67b6875279@nixpkgs.nixlore.dev>
In-Reply-To: <199494@nixpkgs.nixlore.dev>
References: <199494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199494/commits/7b67b68752790eb134e7320e71bcfd3a34851c56
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/desktop-managers/pantheon.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/desktop-managers/pantheon.nix b/nixos/modules/services/x11/desktop-managers/pantheon.nix
index 5c0203224e13..6c48d5149d60 100644
--- a/nixos/modules/services/x11/desktop-managers/pantheon.nix
+++ b/nixos/modules/services/x11/desktop-managers/pantheon.nix
@@ -174,7 +174,7 @@ in
         pkgs.pantheon.gnome-settings-daemon
       ];
       programs.dconf.enable = true;
-      networking.networkmanager.enable = mkDefault true;
+      services.networkmanager.enable = mkDefault true;
 
       # Global environment
       environment.systemPackages = (with pkgs.pantheon; [
