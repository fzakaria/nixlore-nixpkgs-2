From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.dclabel: fix typo
Date: Mon, 08 May 2023 16:26:52 +0000
Message-ID: <230723.patch.1f7f2e8907ca@nixpkgs.nixlore.dev>
In-Reply-To: <230723@nixpkgs.nixlore.dev>
References: <230723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230723/commits/1f7f2e8907cab5886f5febcda999ccb12f0c9eac
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"packge" -> "package"
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21d065b4a97d..ea41fb63ea45 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -77844,7 +77844,7 @@ self: {
          base bytestring cereal containers criterion QuickCheck
          quickcheck-instances
        ];
-       description = "This packge is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package.";
+       description = "This package is deprecated. See the the \"LIO.DCLabel\" in the \"lio\" package.";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        broken = true;
