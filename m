From: "Bryan Richter" <bryan.richter@relexsolutions.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.nanovg: unmark broken
Date: Sat, 21 Aug 2021 15:37:19 +0000
Message-ID: <135082.patch.7b7a74491194@nixpkgs.nixlore.dev>
In-Reply-To: <135082@nixpkgs.nixlore.dev>
References: <135082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135082/commits/7b7a74491194aebd10c87063fb23e02a57c42514
X-GitHub-Login: chreekat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It needed some packages added to cabal2nix, and they've been added.
---
 .../haskell-modules/configuration-hackage2nix/broken.yaml        | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
index 94345e60295d..32e1a86fbe5c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix/broken.yaml
@@ -3194,7 +3194,6 @@ broken-packages:
   - nanomsg-haskell
   - nanoparsec
   - NanoProlog
-  - nanovg
   - nanq
   - naperian
   - naqsha
