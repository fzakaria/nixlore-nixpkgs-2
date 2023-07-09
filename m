From: "dalpd" <denalp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc94.svgcairo: add __CabalEagerPkgConfigWorkaround
Date: Sun, 09 Jul 2023 09:30:59 +0000
Message-ID: <242448.patch.e7bea5ea4d38@nixpkgs.nixlore.dev>
In-Reply-To: <242448@nixpkgs.nixlore.dev>
References: <242448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242448/commits/e7bea5ea4d38c32825c169fe5eb3e66710b1ae66
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 194c7d5db942..462836399603 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -182,6 +182,7 @@ in {
   gi-vte = __CabalEagerPkgConfigWorkaround super.gi-vte;
   haskell-gi = __CabalEagerPkgConfigWorkaround super.haskell-gi;
   haskell-gi-base = __CabalEagerPkgConfigWorkaround super.haskell-gi-base;
+  svgcairo = __CabalEagerPkgConfigWorkaround super.svgcairo;
 
   # Cabal 3.8 bug workaround for applications using haskell-gi family of libraries
   termonad = __CabalEagerPkgConfigWorkaround super.termonad;
