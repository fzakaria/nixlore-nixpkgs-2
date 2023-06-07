From: "Falco Peijnenburg" <falco.peijnenburg@channable.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/79] Remove hydraPlatforms clause for uuagc-cabal
Date: Wed, 07 Jun 2023 10:46:29 +0000
Message-ID: <236431.patch.512c48da84e3@nixpkgs.nixlore.dev>
In-Reply-To: <236431@nixpkgs.nixlore.dev>
References: <236431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236431/commits/512c48da84e313a8656b576efee3c83f8eafb628
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index cb3623f78726..991c1a5c1e45 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -307561,7 +307561,6 @@ self: {
        ];
        description = "Cabal plugin for UUAGC";
        license = lib.licenses.bsd3;
-       hydraPlatforms = lib.platforms.none;
      }) {};
 
   "uuagc-diagrams" = callPackage
