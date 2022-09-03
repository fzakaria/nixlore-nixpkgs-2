From: "David Morgan" <djm_uk@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Improve formatting
Date: Sat, 03 Sep 2022 14:59:00 +0000
Message-ID: <189612.patch.b13d4b0a7af6@nixpkgs.nixlore.dev>
In-Reply-To: <189612@nixpkgs.nixlore.dev>
References: <189612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189612/commits/b13d4b0a7af65393f9d9142f9b53e2d22d52eed1
X-GitHub-Login: deejayem
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 nixos/modules/services/x11/hardware/libinput.nix | 8 +++-----
 1 file changed, 3 insertions(+), 5 deletions(-)

diff --git a/nixos/modules/services/x11/hardware/libinput.nix b/nixos/modules/services/x11/hardware/libinput.nix
index 076fdc79c831..8182a728a446 100644
--- a/nixos/modules/services/x11/hardware/libinput.nix
+++ b/nixos/modules/services/x11/hardware/libinput.nix
@@ -159,11 +159,9 @@ let cfg = config.services.xserver.libinput;
       tappingButtonMap = mkOption {
         type = types.nullOr (types.enum [ "lrm" "lmr" ]);
         default = null;
-        description =
-          ''
-            Set   the   button   mapping   for   1/2/3-finger   taps  to  left/right/middle  or
-            left/middle/right, respectively.
-          '';
+        description = ''
+          Set the button mapping for 1/2/3-finger taps to left/right/middle or left/middle/right, respectively.
+        '';
       };
 
       tappingDragLock = mkOption {
