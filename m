From: "Markus Hauck" <markus1189@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.holmes: unbreak
Date: Tue, 05 Jan 2021 07:36:05 +0000
Message-ID: <108459.patch.00a90e9cf8a0@nixpkgs.nixlore.dev>
In-Reply-To: <108459@nixpkgs.nixlore.dev>
References: <108459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108459/commits/00a90e9cf8a02541dd09ed07f0ec3bc9aee0f482
X-GitHub-Login: markus1189
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks to https://github.com/i-am-tom/holmes/pull/15 `holmes` now
builds successfully :tada:
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index cf9d977b26dc..6f21f0dd4ef9 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -6460,7 +6460,6 @@ broken-packages:
   - hol
   - hold-em
   - hole
-  - holmes
   - Holumbus-Searchengine
   - holy-project
   - homeomorphic
