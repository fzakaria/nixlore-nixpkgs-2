From: "fetsorn" <fetsorn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] haskellPackages.RBTree: fix typo
Date: Mon, 08 May 2023 16:21:39 +0000
Message-ID: <230721.patch.5b0b5c8d3a22@nixpkgs.nixlore.dev>
In-Reply-To: <230721@nixpkgs.nixlore.dev>
References: <230721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230721/commits/5b0b5c8d3a22060111b3c632630164a54e3cc077
X-GitHub-Login: fetsorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"implemetation" -> "implementation"
---
 pkgs/development/haskell-modules/hackage-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
index 21d065b4a97d..d51eb0c311a1 100644
--- a/pkgs/development/haskell-modules/hackage-packages.nix
+++ b/pkgs/development/haskell-modules/hackage-packages.nix
@@ -17394,7 +17394,7 @@ self: {
        version = "0.0.5";
        sha256 = "0p46b105lixbxqjz8pwxf4asl4s7zdh2ss3nvgmp1rclqfg6cwrq";
        libraryHaskellDepends = [ base ];
-       description = "Pure haskell Red-Black-Tree implemetation";
+       description = "Pure haskell Red-Black-Tree implementation";
        license = lib.licenses.bsd3;
      }) {};
 
