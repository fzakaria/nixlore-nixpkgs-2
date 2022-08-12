From: =?utf-8?q?Janne_He=C3=9F?= <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] Revert "Update nixos/modules/services/misc/tautulli.nix"
Date: Fri, 12 Aug 2022 15:24:30 +0000
Message-ID: <186303.patch.5846c487c19c@nixpkgs.nixlore.dev>
In-Reply-To: <186303@nixpkgs.nixlore.dev>
References: <186303@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186303/commits/5846c487c19c548351d63585149ce3a6d623316b
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This reverts commit abf2fa272e59f77037f6fa0af4cc5883e573d6ff.
---
 nixos/modules/services/misc/tautulli.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
index 601d48ce35f3..3de24a24dac1 100644
--- a/nixos/modules/services/misc/tautulli.nix
+++ b/nixos/modules/services/misc/tautulli.nix
@@ -35,7 +35,7 @@ in
       openFirewall = mkOption {
         type = types.bool;
         default = false;
-        description = lib.mdDoc "Open ports in the firewall for Tautulli.";
+        description = "Open ports in the firewall for Tautulli.";
       };
 
       user = mkOption {
