From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/59] haskell.packages.ghc921: jailbreak splitmix
Date: Mon, 20 Sep 2021 00:51:09 +0000
Message-ID: <138596.patch.d7a85018482d@nixpkgs.nixlore.dev>
In-Reply-To: <138596@nixpkgs.nixlore.dev>
References: <138596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138596/commits/d7a85018482d184f4043b6fac356e9aff05e3800
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

splitmix already has a commit that fixes the version bounds for GHC
9.2.1 but has not had a release since then.
---
 pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
index 4177d1a9a298..1e8f3254af75 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.2.x.nix
@@ -68,6 +68,7 @@ self: super: {
   resolv = doJailbreak super.resolv;
   singleton-bool = doJailbreak super.singleton-bool;
   split = doJailbreak super.split;
+  splitmix = doJailbreak super.splitmix;
   tar = doJailbreak super.tar;
   time-compat = doJailbreak super.time-compat;
   vector = doJailbreak (dontCheck super.vector);
