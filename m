From: "Jappie Klooster" <jappieklooster@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/12] haskellPackages.xlsx: unbreak
Date: Fri, 26 Feb 2021 23:02:14 +0000
Message-ID: <114517.patch.17e1d2497112@nixpkgs.nixlore.dev>
In-Reply-To: <114517@nixpkgs.nixlore.dev>
References: <114517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114517/commits/17e1d2497112edfe8120538a3a0cee8e6d095f5b
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With binary search fixed, this package now also works.
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index df7c51256f4d..e01e2163d726 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -11487,7 +11487,6 @@ broken-packages:
   - xleb
   - xls
   - xlsior
-  - xlsx
   - xlsx-tabular
   - xlsx-templater
   - xml-catalog
