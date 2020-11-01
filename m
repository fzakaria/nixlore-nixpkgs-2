From: "Poscat" <poscat@mail.poscat.moe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] nixos/window-managers/none: remove
Date: Sun, 01 Nov 2020 06:31:20 +0000
Message-ID: <102322.patch.bdeaec92b637@nixpkgs.nixlore.dev>
In-Reply-To: <102322@nixpkgs.nixlore.dev>
References: <102322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102322/commits/bdeaec92b637541c80757135a5a1af53dedca27f
X-GitHub-Login: poscat0x04
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/module-list.nix                       |  1 -
 nixos/modules/services/x11/window-managers/none.nix | 12 ------------
 2 files changed, 13 deletions(-)
 delete mode 100644 nixos/modules/services/x11/window-managers/none.nix

diff --git a/nixos/modules/module-list.nix b/nixos/modules/module-list.nix
index f64f2dbb2cb2..0739572cd8b1 100644
--- a/nixos/modules/module-list.nix
+++ b/nixos/modules/module-list.nix
@@ -965,7 +965,6 @@
   ./services/x11/window-managers/icewm.nix
   ./services/x11/window-managers/bspwm.nix
   ./services/x11/window-managers/metacity.nix
-  ./services/x11/window-managers/none.nix
   ./services/x11/window-managers/twm.nix
   ./services/x11/window-managers/windowlab.nix
   ./services/x11/window-managers/wmii.nix
diff --git a/nixos/modules/services/x11/window-managers/none.nix b/nixos/modules/services/x11/window-managers/none.nix
deleted file mode 100644
index 84cf1d770776..000000000000
--- a/nixos/modules/services/x11/window-managers/none.nix
+++ /dev/null
@@ -1,12 +0,0 @@
-{
-  services = {
-    xserver = {
-      windowManager = {
-        session = [{
-          name = "none";
-          start = "";
-        }];
-      };
-    };
-  };
-}
