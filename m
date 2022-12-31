From: "Philip Munksgaard" <philip@munksgaard.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.graphmod: Remove broken status
Date: Sat, 31 Dec 2022 09:50:23 +0000
Message-ID: <208474.patch.c78771df614d@nixpkgs.nixlore.dev>
In-Reply-To: <208474@nixpkgs.nixlore.dev>
References: <208474@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208474/commits/c78771df614d98997aca59b81c3f4c4cd9f390e7
X-GitHub-Login: Munksgaard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/haskell-modules/hackage-packages.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index a8a151385cf6..4e0e47890553 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -119953,7 +119953,6 @@ self: {
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "graphmod";
-       broken = true;
      }) {};
 
   "graphmod-plugin" = callPackage
