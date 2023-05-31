From: "BobTheBob9" <for.oliver.kirkham@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] fixup description function (not sure how this actually built)
Date: Wed, 31 May 2023 21:44:59 +0000
Message-ID: <235274.patch.d1452b4c1dc5@nixpkgs.nixlore.dev>
In-Reply-To: <235274@nixpkgs.nixlore.dev>
References: <235274@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235274/commits/d1452b4c1dc5bc296014cf546bd431625cc547c9
X-GitHub-Login: BobTheBob9
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/programs/steam.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/programs/steam.nix b/nixos/modules/programs/steam.nix
index cd646dedea23..0e6d4903dec7 100644
--- a/nixos/modules/programs/steam.nix
+++ b/nixos/modules/programs/steam.nix
@@ -85,7 +85,7 @@ in {
     localNetworkGameTransfers.openFirewall = mkOption {
       type = types.bool;
       default = false;
-      description = lib.mcDoc ''
+      description = lib.mdDoc ''
         Open ports for Steam Local Network Game Transfers.
       '';
     };
