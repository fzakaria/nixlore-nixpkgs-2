From: "Jack Kelly" <jack@jackkelly.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/23] haskellPackages.hoist-error: not broken
Date: Fri, 18 Dec 2020 10:59:22 +0000
Message-ID: <107144.patch.aff8bc92aeea@nixpkgs.nixlore.dev>
In-Reply-To: <107144@nixpkgs.nixlore.dev>
References: <107144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107144/commits/aff8bc92aeeaec986c4449c76b5d2b6974d14713
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index c968dc3fcf23..fc793abfd564 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6451,7 +6451,6 @@ broken-packages:
   - hogre
   - hogre-examples
   - hois
-  - hoist-error
   - hol
   - hold-em
   - hole
