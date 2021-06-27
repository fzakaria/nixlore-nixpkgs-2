From: "kat witch" <kat@kittywit.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/fvwm: gestures -> enableGestures as of #118256
Date: Sun, 27 Jun 2021 21:26:54 +0000
Message-ID: <128461.patch.89d272382031@nixpkgs.nixlore.dev>
In-Reply-To: <128461@nixpkgs.nixlore.dev>
References: <128461@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128461/commits/89d27238203125dc5bf6072af6f09edb3379a9c6
X-GitHub-Login: kittywitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/x11/window-managers/fvwm.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/x11/window-managers/fvwm.nix b/nixos/modules/services/x11/window-managers/fvwm.nix
index 9a51b9cd6602..e283886ecc40 100644
--- a/nixos/modules/services/x11/window-managers/fvwm.nix
+++ b/nixos/modules/services/x11/window-managers/fvwm.nix
@@ -4,7 +4,7 @@ with lib;
 
 let
   cfg = config.services.xserver.windowManager.fvwm;
-  fvwm = pkgs.fvwm.override { gestures = cfg.gestures; };
+  fvwm = pkgs.fvwm.override { enableGestures = cfg.gestures; };
 in
 
 {
