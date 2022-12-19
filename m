From: "MatthiasBenaets" <matthias.benaets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] set fedml option to false
Date: Mon, 19 Dec 2022 23:28:51 +0000
Message-ID: <206941.patch.d94eef93f4e6@nixpkgs.nixlore.dev>
In-Reply-To: <206941@nixpkgs.nixlore.dev>
References: <206941@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206941/commits/d94eef93f4e6044ff275eea2e7ed87bd183dacc4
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
