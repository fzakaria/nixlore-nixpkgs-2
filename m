From: "Giacomo" <giacomogiorgianni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update perseus
Date: Sun, 26 Jun 2022 21:42:00 +0000
Message-ID: <179257.patch.22bccbcd9780@nixpkgs.nixlore.dev>
In-Reply-To: <179257@nixpkgs.nixlore.dev>
References: <179257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179257/commits/22bccbcd9780c39ab08f4791e1de401b306a3923
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

delete space
---
 pkgs/applications/science/math/perseus/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/applications/science/math/perseus/default.nix b/pkgs/applications/science/math/perseus/default.nix
index 5c1ed3e0a939..d9921e68edb1 100644
--- a/pkgs/applications/science/math/perseus/default.nix
+++ b/pkgs/applications/science/math/perseus/default.nix
@@ -13,9 +13,7 @@ stdenv.mkDerivation {
   };
 
   sourceRoot = ".";
-  
-  NIX_CFLAGS_COMPILE = [ "-std=c++14" ];  # Otherwise it does not compile 
-  
+  NIX_CFLAGS_COMPILE = [ "-std=c++14" ];
   buildPhase = ''
     g++ Pers.cpp -O3 -fpermissive -o perseus
   '';
