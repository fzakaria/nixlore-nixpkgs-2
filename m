From: "Winter" <winter@winter.cafe>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update nixos/modules/services/misc/tautulli.nix
Date: Fri, 12 Aug 2022 02:55:18 +0000
Message-ID: <186222.patch.e1843c475cee@nixpkgs.nixlore.dev>
In-Reply-To: <186222@nixpkgs.nixlore.dev>
References: <186222@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186222/commits/e1843c475cee449ae93fe2be602c7c6e9c850b85
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d120dd0a0f213650cea1f99296ba8e5dde429879)
---
 nixos/modules/services/misc/tautulli.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/misc/tautulli.nix b/nixos/modules/services/misc/tautulli.nix
index 3de24a24dac1..601d48ce35f3 100644
--- a/nixos/modules/services/misc/tautulli.nix
+++ b/nixos/modules/services/misc/tautulli.nix
@@ -35,7 +35,7 @@ in
       openFirewall = mkOption {
         type = types.bool;
         default = false;
-        description = "Open ports in the firewall for Tautulli.";
+        description = lib.mdDoc "Open ports in the firewall for Tautulli.";
       };
 
       user = mkOption {
