From: "galagora" <lightningstrikeiv@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/6] haskell-language-server: ghc-exactprint update
Date: Fri, 11 Sep 2020 08:33:52 +0000
Message-ID: <97744.patch.da9d7a4a7509@nixpkgs.nixlore.dev>
In-Reply-To: <97744@nixpkgs.nixlore.dev>
References: <97744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97744/commits/da9d7a4a7509c31f08d67dfcf19c379312e10ca8
X-GitHub-Login: Galagora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

0.6.2 -> 0.6.3.2
---
 pkgs/development/haskell-modules/configuration-common.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
index 95214676ad41..29ee9d481584 100644
--- a/pkgs/development/haskell-modules/configuration-common.nix
+++ b/pkgs/development/haskell-modules/configuration-common.nix
@@ -1486,6 +1486,7 @@ self: super: {
     # brittany has an aeson upper bound of 1.5
     brittany = hls-brittany;
     data-tree-print = doJailbreak super.data-tree-print;
+    ghc-exactprint = dontCheck super.ghc-exactprint_0_6_3_2;
   };
   in {
     # jailbreaking for hie-bios 0.7.0 (upstream PR: https://github.com/haskell/haskell-language-server/pull/357)
