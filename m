From: "Anton-Latukha" <anton.latukha@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/25] hnix: rm from broken-packages
Date: Thu, 04 Jun 2020 05:17:12 +0000
Message-ID: <89456.patch.c9b67ee80236@nixpkgs.nixlore.dev>
In-Reply-To: <89456@nixpkgs.nixlore.dev>
References: <89456@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89456/commits/c9b67ee802360d33c617cce8ea5501f6c2b60396
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

M  pkgs/development/haskell-modules/configuration-hackage2nix.yaml
---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index e1d9cd40ce59..1b02c07bbc20 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -5993,7 +5993,6 @@ broken-packages:
   - hmt-diagrams
   - hmumps
   - hnetcdf
-  - hnix
   - hnix-store-remote
   - HNM
   - hnormalise
