From: "Giacomo" <giacomogiorgianni@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] Update perseus
Date: Sun, 26 Jun 2022 21:41:58 +0000
Message-ID: <179257.patch.923e4415d26d@nixpkgs.nixlore.dev>
In-Reply-To: <179257@nixpkgs.nixlore.dev>
References: <179257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179257/commits/923e4415d26da2db76229c1ab10c5a4be5752746
X-GitHub-Login: mrbitt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

add space in line 17
---
 pkgs/applications/science/math/perseus/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/applications/science/math/perseus/default.nix b/pkgs/applications/science/math/perseus/default.nix
index a9cf6e1b018d..353d6691a9c9 100644
--- a/pkgs/applications/science/math/perseus/default.nix
+++ b/pkgs/applications/science/math/perseus/default.nix
@@ -13,7 +13,9 @@ stdenv.mkDerivation {
   };
 
   sourceRoot = ".";
+  
   NIX_CFLAGS_COMPILE = [ "-std=c++14" ];  # Otherwise it does not compile 
+  
   buildPhase = ''
     g++ Pers.cpp -O3 -fpermissive -o perseus
   '';
