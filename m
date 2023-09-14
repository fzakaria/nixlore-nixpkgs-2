From: "Dennis Gosnell" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/60] haskell.packages.ghc96.ormolu: 0.7.1.0 -> 0.7.2.0
Date: Thu, 14 Sep 2023 00:02:14 +0000
Message-ID: <255037.patch.26d55116d768@nixpkgs.nixlore.dev>
In-Reply-To: <255037@nixpkgs.nixlore.dev>
References: <255037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255037/commits/26d55116d7683466534f8f7fef80342012af014f
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
index b376e2a5f69e..82c5878a3ca0 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.6.x.nix
@@ -176,7 +176,7 @@ self: super: {
     };
 
   fourmolu = super.fourmolu_0_14_0_0;
-  ormolu = super.ormolu_0_7_1_0;
+  ormolu = super.ormolu_0_7_2_0;
   stylish-haskell = super.stylish-haskell_0_14_5_0;
 
   # Newer version of servant required for GHC 9.6
