From: "Magnus Therning" <magnus@therning.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] haskellPackages.openapi3: unbreak
Date: Fri, 23 Apr 2021 21:25:46 +0000
Message-ID: <120467.patch.b84d1ee65cbe@nixpkgs.nixlore.dev>
In-Reply-To: <120467@nixpkgs.nixlore.dev>
References: <120467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120467/commits/b84d1ee65cbef5e110e0385f90a26dd1151c11d1
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 191b47acbbf6..0e8bdd9da783 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -8691,7 +8691,6 @@ broken-packages:
   - openai-servant
   - openapi-petstore
   - openapi-typed
-  - openapi3
   - openapi3-code-generator
   - opench-meteo
   - OpenCL
