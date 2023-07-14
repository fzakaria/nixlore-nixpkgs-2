From: "Robert Hensing" <robert@roberthensing.nl>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] haskellPackages.attoparsec-iso8601: Remove redundant override
Date: Fri, 14 Jul 2023 17:02:06 +0000
Message-ID: <243514.patch.c2431c66427a@nixpkgs.nixlore.dev>
In-Reply-To: <243514@nixpkgs.nixlore.dev>
References: <243514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243514/commits/c2431c66427ac717ee02c42d3e1a85a3bf96df47
X-GitHub-Login: nomeata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The generated package at that attribute has the same version.
---
 pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix | 3 ---
 1 file changed, 3 deletions(-)

diff --git a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
index cb785b196137..56848287c52d 100644
--- a/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
+++ b/pkgs/development/haskell-modules/configuration-ghc-9.4.x.nix
@@ -162,9 +162,6 @@ in {
   })
     self.ghc-exactprint_1_6_1_3;
 
-  # needed to build servant
-  attoparsec-iso8601 = super.attoparsec-iso8601_1_1_0_0;
-
   # requires newer versions to work with GHC 9.4
   swagger2 = dontCheck super.swagger2;
   servant = doJailbreak super.servant;
