From: "Peter Simons" <simons@cryp.to>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/42] hackage2nix: disable broken builds to avoid evaluation errors on Hydra
Date: Sat, 06 Mar 2021 14:37:09 +0000
Message-ID: <115256.patch.58f426fd6dcd@nixpkgs.nixlore.dev>
In-Reply-To: <115256@nixpkgs.nixlore.dev>
References: <115256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115256/commits/58f426fd6dcd81e9de1538299a946188383519a4
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e6ff51780d9c..96c8df9ac473 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9192,6 +9192,7 @@ broken-packages:
   - provenience
   - proxy-kindness
   - proxy-mapping
+  - prune-juice
   - psc-ide
   - pseudo-boolean
   - pseudo-trie
@@ -10005,6 +10006,7 @@ broken-packages:
   - sha1
   - shade
   - shadower
+  - shake-bench
   - shake-bindist
   - shake-cabal-build
   - shake-dhall
