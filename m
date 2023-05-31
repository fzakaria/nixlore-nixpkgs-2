From: "BobTheBob9" <for.oliver.kirkham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] remove unnecessary source comment (adding to pr description) and fixup syntax
Date: Wed, 31 May 2023 21:44:58 +0000
Message-ID: <235274.patch.a034341c7a1b@nixpkgs.nixlore.dev>
In-Reply-To: <235274@nixpkgs.nixlore.dev>
References: <235274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235274/commits/a034341c7a1bd50a3e09cafa7e4622f359a56a37
X-GitHub-Login: BobTheBob9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index 410a3223926b..cd646dedea23 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -157,8 +157,8 @@ in {
         allowedUDPPorts = [ 27015 ]; # Gameplay traffic
       })
 
-      mkIf cfg.localNetworkGameTransfers.openFirewall {
-        allowedTCPPorts = [ 24070 ]; # Local game transfers require port 24070 open, as shown here https://help.steampowered.com/en/faqs/view/46BD-6BA8-B012-CE43
+      (mkIf cfg.localNetworkGameTransfers.openFirewall {
+        allowedTCPPorts = [ 24070 ];
       })
     ];
   };
