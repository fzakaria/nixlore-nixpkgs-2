From: "Nathan Viets" <nathan.g.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] set default for fedml to false
Date: Mon, 19 Dec 2022 23:40:15 +0000
Message-ID: <206944.patch.9752cdc3025a@nixpkgs.nixlore.dev>
In-Reply-To: <206944@nixpkgs.nixlore.dev>
References: <206944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206944/commits/9752cdc3025a09be8b5f8bb22b260c527b2892a6
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/xgboost/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/xgboost/default.nix b/pkgs/development/libraries/xgboost/default.nix
index e976c1441f77..5138f790e1b9 100644
--- a/pkgs/development/libraries/xgboost/default.nix
+++ b/pkgs/development/libraries/xgboost/default.nix
@@ -7,7 +7,7 @@
 , doCheck ? true
 , cudaSupport ? config.cudaSupport or false
 , ncclSupport ? false
-, fedmlSupport ? true
+, fedmlSupport ? false
 , cudaPackages
 , llvmPackages
 , grpc
