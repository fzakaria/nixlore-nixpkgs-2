From: "Luis Chavarriaga" <luischa123@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/20] haskellPackages.{H, inline-r}: not broken
Date: Fri, 16 Apr 2021 18:29:33 +0000
Message-ID: <119652.patch.dc367f6507cc@nixpkgs.nixlore.dev>
In-Reply-To: <119652@nixpkgs.nixlore.dev>
References: <119652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119652/commits/dc367f6507ccc892683b7d2a8b8a0d808010c028
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These packages were marked as broken but build fine and pass their
respective tests.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 32561bf51d0f..c0d9d803cd46 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5951,7 +5951,6 @@ broken-packages:
   - gw
   - gyah-bin
   - gym-http-api
-  - H
   - h-booru
   - h-gpgme
   - h-reversi
@@ -7193,7 +7192,6 @@ broken-packages:
   - inject-function
   - inline-asm
   - inline-java
-  - inline-r
   - inserts
   - inspector-wrecker
   - instana-haskell-trace-sdk
