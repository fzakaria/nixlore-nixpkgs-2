From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.sql-simple-pool: fix typo
Date: Mon, 08 May 2023 16:29:47 +0000
Message-ID: <230725.patch.cfda7446e131@nixpkgs.nixlore.dev>
In-Reply-To: <230725@nixpkgs.nixlore.dev>
References: <230725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230725/commits/cfda7446e131505316da44c428f682e568740e40
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"conection" -> "connection"
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21d065b4a97d..91f38824ac66 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -274039,7 +274039,7 @@ self: {
          base data-default-class monad-control resource-pool sql-simple text
          time
        ];
-       description = "conection pool for sql-simple";
+       description = "connection pool for sql-simple";
        license = lib.licenses.mit;
        hydraPlatforms = lib.platforms.none;
      }) {};
