From: "Jonas Heinrich" <onny@project-insanity.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update default.nix
Date: Fri, 29 Jul 2022 17:19:12 +0000
Message-ID: <183740.patch.fca9580ec577@nixpkgs.nixlore.dev>
In-Reply-To: <183740@nixpkgs.nixlore.dev>
References: <183740@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183740/commits/fca9580ec577a91097f487e86e4d09c9d1e63e05
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/pqrs/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/tools/pqrs/default.nix b/pkgs/development/tools/pqrs/default.nix
index 8b46d140a7a4..6753446e4f44 100644
--- a/pkgs/development/tools/pqrs/default.nix
+++ b/pkgs/development/tools/pqrs/default.nix
@@ -14,7 +14,6 @@ rustPlatform.buildRustPackage rec {
   cargoSha256 = "sha256-3mrNS0zNgsG7mX3RileFLi5iw3SrlEQC96FSANjpKT8=";
 
   meta = with lib; {
-    broken = true; # since 2021-07-05 on hydra
     description = "CLI tool to inspect Parquet files";
     homepage = "https://github.com/manojkarthick/pqrs";
     license = with licenses; [ mit /* or */ asl20 ];
