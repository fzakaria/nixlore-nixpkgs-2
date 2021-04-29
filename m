From: "Florian Klink" <flokli@flokli.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cage: drop maintainership
Date: Thu, 29 Apr 2021 16:01:51 +0000
Message-ID: <121174.patch.9b87ba6202b4@nixpkgs.nixlore.dev>
In-Reply-To: <121174@nixpkgs.nixlore.dev>
References: <121174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121174/commits/9b87ba6202b4c53472423afca6e12bd77d62c924
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I cannot currently maintain this, as I don't have access to the hardware
running it anymore.
---
 nixos/modules/services/wayland/cage.nix | 2 +-
 nixos/tests/cage.nix                    | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/services/wayland/cage.nix b/nixos/modules/services/wayland/cage.nix
index 14d84c4ce0f9..2e71abb69fc4 100644
--- a/nixos/modules/services/wayland/cage.nix
+++ b/nixos/modules/services/wayland/cage.nix
@@ -93,6 +93,6 @@ in {
     systemd.defaultUnit = "graphical.target";
   };
 
-  meta.maintainers = with lib.maintainers; [ matthewbauer flokli ];
+  meta.maintainers = with lib.maintainers; [ matthewbauer ];
 
 }
diff --git a/nixos/tests/cage.nix b/nixos/tests/cage.nix
index 1ae07b6fd2ff..2d4dacfc0e7f 100644
--- a/nixos/tests/cage.nix
+++ b/nixos/tests/cage.nix
@@ -3,7 +3,7 @@ import ./make-test-python.nix ({ pkgs, ...} :
 {
   name = "cage";
   meta = with pkgs.lib.maintainers; {
-    maintainers = [ matthewbauer flokli ];
+    maintainers = [ matthewbauer ];
   };
 
   machine = { ... }:
