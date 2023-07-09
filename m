From: "dalpd" <denalp@proton.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc94.gtk3: add __CabalEagerPkgConfigWorkaround
Date: Sun, 09 Jul 2023 09:37:05 +0000
Message-ID: <242449.patch.64e29561f405@nixpkgs.nixlore.dev>
In-Reply-To: <242449@nixpkgs.nixlore.dev>
References: <242449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242449/commits/64e29561f405dd4c9ce60af74f507edd984ac167
X-GitHub-Login: dalpd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index 194c7d5db942..4f2d2bfa9864 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -182,6 +182,7 @@ in {
   gi-vte = __CabalEagerPkgConfigWorkaround super.gi-vte;
   haskell-gi = __CabalEagerPkgConfigWorkaround super.haskell-gi;
   haskell-gi-base = __CabalEagerPkgConfigWorkaround super.haskell-gi-base;
+  gtk3 = __CabalEagerPkgConfigWorkaround super.gtk3;
 
   # Cabal 3.8 bug workaround for applications using haskell-gi family of libraries
   termonad = __CabalEagerPkgConfigWorkaround super.termonad;
