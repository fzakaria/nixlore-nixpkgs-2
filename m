From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.test-sandbox-compose: fix typo
Date: Mon, 08 May 2023 16:31:29 +0000
Message-ID: <230726.patch.004c3f3c59fd@nixpkgs.nixlore.dev>
In-Reply-To: <230726@nixpkgs.nixlore.dev>
References: <230726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230726/commits/004c3f3c59fddbfc967ee93ba9adb7792553aa3d
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"enviroments" -> "environments"
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21d065b4a97d..4c170a6b2fc9 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -289687,7 +289687,7 @@ self: {
          base bytestring cabal-test-bin hspec hspec-test-sandbox process
          shakespeare test-sandbox text unix
        ];
-       description = "Lightweight development enviroments using test-sandbox";
+       description = "Lightweight development environments using test-sandbox";
        license = lib.licenses.bsd3;
        hydraPlatforms = lib.platforms.none;
        mainProgram = "test-sandbox-compose";
