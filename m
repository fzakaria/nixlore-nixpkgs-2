From: "Magnus Therning" <magnus@therning.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] haskellPackages.servant-openapi3: unbreak
Date: Fri, 23 Apr 2021 21:25:47 +0000
Message-ID: <120467.patch.5995d5237e3c@nixpkgs.nixlore.dev>
In-Reply-To: <120467@nixpkgs.nixlore.dev>
References: <120467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120467/commits/5995d5237e3c5ed5592be753cf8870935229dab6
X-GitHub-Login: magthe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/configuration-hackage2nix.yaml | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
index 0e8bdd9da783..1fd7b35497f5 100644
--- a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
+++ b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
@@ -10045,7 +10045,6 @@ broken-packages:
   - servant-multipart
   - servant-namedargs
   - servant-nix
-  - servant-openapi3
   - servant-pagination
   - servant-pandoc
   - servant-polysemy
