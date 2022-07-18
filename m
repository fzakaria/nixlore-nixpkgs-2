From: "Felix Springer" <felixspringer149@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.monad-control-identity: mark as unbroken
Date: Mon, 18 Jul 2022 19:51:12 +0000
Message-ID: <182006.patch.ed46bd98229e@nixpkgs.nixlore.dev>
In-Reply-To: <182006@nixpkgs.nixlore.dev>
References: <182006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182006/commits/ed46bd98229efa3cec1e57c56f70c7e764b00c0c
X-GitHub-Login: jumper149
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Release 0.2.0.0 supports GHC 9.0.2.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index ea6e6dd95171..11ef4a127120 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3311,7 +3311,6 @@ broken-packages:
   - MonadCatchIO-transformers
   - monad-choice
   - MonadCompose
-  - monad-control-identity
   - monad-fork
   - monad-http
   - monadiccp
