From: "Jens Nolte" <git@queezle.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskell.packages.ghc921: jailbreak splitmix
Date: Wed, 29 Sep 2021 17:18:27 +0000
Message-ID: <139944.patch.805c4c51e439@nixpkgs.nixlore.dev>
In-Reply-To: <139944@nixpkgs.nixlore.dev>
References: <139944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139944/commits/805c4c51e4394a202c163a75018398ddaf466d01
X-GitHub-Login: queezle42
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
