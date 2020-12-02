From: "Nathan van Doorn" <nvd1234@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] haskellPackages.quadratic-irrational: mark as not broken
Date: Wed, 02 Dec 2020 12:12:08 +0000
Message-ID: <105690.patch.86298f50cdbe@nixpkgs.nixlore.dev>
In-Reply-To: <105690@nixpkgs.nixlore.dev>
References: <105690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105690/commits/86298f50cdbe143294b0819d9d5eeda3aa3b07d6
X-GitHub-Login: Taneb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 153254369045..2cd19c5ddd1c 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -9042,7 +9042,6 @@ broken-packages:
   - qtah-generator
   - qtah-qt5
   - QuadEdge
-  - quadratic-irrational
   - QuadTree
   - quantfin
   - quantification
