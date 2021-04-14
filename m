From: "jacereda" <jacereda@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] sysbench: use specific flag to disable gcc-arch
Date: Wed, 14 Apr 2021 21:08:02 +0000
Message-ID: <119463.patch.9f3eda1b6d4d@nixpkgs.nixlore.dev>
In-Reply-To: <119463@nixpkgs.nixlore.dev>
References: <119463@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119463/commits/9f3eda1b6d4d691d3654c6e6813f3ed081c2dabf
X-GitHub-Login: jacereda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Robert Schütz <rschuetz17@gmail.com>
---
 pkgs/development/tools/misc/sysbench/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/sysbench/default.nix b/pkgs/development/tools/misc/sysbench/default.nix
index 1eabc7b27029..1e65506d1a0f 100644
--- a/pkgs/development/tools/misc/sysbench/default.nix
+++ b/pkgs/development/tools/misc/sysbench/default.nix
@@ -16,7 +16,7 @@ stdenv.mkDerivation rec {
     sha256 = "1sanvl2a52ff4shj62nw395zzgdgywplqvwip74ky8q7s6qjf5qy";
   };
 
-  configureFlags = [ "--with-gcc-arch=unknown" ];
+  configureFlags = [ "--without-gcc-arch" ];
 
   enableParallelBuilding = true;
 
