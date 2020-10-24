From: "WORLDofPEACE" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/tools: don't call Plasma KDE
Date: Sat, 24 Oct 2020 15:37:22 +0000
Message-ID: <101565.patch.46cecda569e7@nixpkgs.nixlore.dev>
In-Reply-To: <101565@nixpkgs.nixlore.dev>
References: <101565@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101565/commits/46cecda569e749584289388feabfcc09a127ca28
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3b20eb47f1ec6f6b02943a95be964fac80db136a)
---
 nixos/modules/installer/tools/tools.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/installer/tools/tools.nix b/nixos/modules/installer/tools/tools.nix
index 0ac9d216fa4e..999306137ee0 100644
--- a/nixos/modules/installer/tools/tools.nix
+++ b/nixos/modules/installer/tools/tools.nix
@@ -168,7 +168,7 @@ in
         # Enable touchpad support (enabled default in most desktopManager).
         # services.xserver.libinput.enable = true;
 
-        # Enable the KDE Desktop Environment.
+        # Enable the Plasma 5 Desktop Environment.
         # services.xserver.displayManager.sddm.enable = true;
         # services.xserver.desktopManager.plasma5.enable = true;
 
