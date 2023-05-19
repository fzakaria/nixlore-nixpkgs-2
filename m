From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/57] haskellPackages.swarm: update dependent brick version
Date: Fri, 19 May 2023 23:46:46 +0000
Message-ID: <232914.patch.19f89fd15edb@nixpkgs.nixlore.dev>
In-Reply-To: <232914@nixpkgs.nixlore.dev>
References: <232914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232914/commits/19f89fd15edb7ce9fca55214ddf824a966573541
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-common.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index bb45bc591120..d35ef0b9bf33 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -2514,7 +2514,7 @@ self: super: {
   # 2022-11-15: Needs newer witch package and brick 1.3 which in turn works with text-zipper 0.12
   # Other dependencies are resolved with doJailbreak for both swarm and brick_1_3
   swarm = doJailbreak (super.swarm.override {
-    brick = doJailbreak (dontCheck super.brick_1_7);
+    brick = doJailbreak (dontCheck super.brick_1_9);
   });
 
   # Too strict upper bound on bytestring
