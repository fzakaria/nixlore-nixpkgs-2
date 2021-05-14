From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] cd-hit: add comment for an upstream issue
Date: Fri, 14 May 2021 19:33:31 +0000
Message-ID: <123026.patch.e7b2fbb61fa4@nixpkgs.nixlore.dev>
In-Reply-To: <123026@nixpkgs.nixlore.dev>
References: <123026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123026/commits/e7b2fbb61fa4f21cc82519c399b86dd661b5f5f4
X-GitHub-Login: stephank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/cd-hit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/science/biology/cd-hit/default.nix b/pkgs/applications/science/biology/cd-hit/default.nix
index 061d9994721f..ba1d6c27ccb1 100644
--- a/pkgs/applications/science/biology/cd-hit/default.nix
+++ b/pkgs/applications/science/biology/cd-hit/default.nix
@@ -17,7 +17,7 @@ stdenv.mkDerivation rec {
   buildInputs = lib.optional stdenv.cc.isClang openmp;
 
   makeFlags = [
-    "CC=${stdenv.cc.targetPrefix}c++"
+    "CC=${stdenv.cc.targetPrefix}c++" # remove once https://github.com/weizhongli/cdhit/pull/114 is merged
     "PREFIX=$(out)/bin"
   ];
 
