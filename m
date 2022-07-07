From: "Gytis Ivaskevicius" <gytis02.21@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Fix 'pkgs.callOverlay' docs
Date: Thu, 07 Jul 2022 17:36:46 +0000
Message-ID: <180557.patch.8babe0e05de4@nixpkgs.nixlore.dev>
In-Reply-To: <180557@nixpkgs.nixlore.dev>
References: <180557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180557/commits/8babe0e05de447be32d0e3985cae96f5b376ff48
X-GitHub-Login: gytis-ivaskevicius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/pkgs-lib/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/pkgs-lib/default.nix b/pkgs/pkgs-lib/default.nix
index 552620d4acbc..422128a033c2 100644
--- a/pkgs/pkgs-lib/default.nix
+++ b/pkgs/pkgs-lib/default.nix
@@ -32,7 +32,7 @@
     Type: callOverlays :: [pkgs -> pkgs -> attrs] -> attrs
 
     Example:
-      evalOverlays [(final: prev: { a = 42; }) (final: prev: { b = 123; })]
+      callOverlays [(final: prev: { a = 42; }) (final: prev: { b = 123; })]
       => { a = 42; b = 123; }
   */
   callOverlays = overlays:
