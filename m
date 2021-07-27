From: "Thomas Gerbet" <thomas@gerbet.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b3sum: 0.3.8 -> 1.0.0
Date: Tue, 27 Jul 2021 19:42:34 +0000
Message-ID: <131725.patch.87f263b3a3b6@nixpkgs.nixlore.dev>
In-Reply-To: <131725@nixpkgs.nixlore.dev>
References: <131725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131725/commits/87f263b3a3b611cbb2688eb417cc4d3d90af2873
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/BLAKE3-team/BLAKE3/releases/tag/1.0.0
---
 pkgs/tools/security/b3sum/default.nix | 7 ++++---
 1 file changed, 4 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/b3sum/default.nix b/pkgs/tools/security/b3sum/default.nix
index 1d9b2f66debf..812f3c11c47e 100644
--- a/pkgs/tools/security/b3sum/default.nix
+++ b/pkgs/tools/security/b3sum/default.nix
@@ -2,18 +2,19 @@
 
 rustPlatform.buildRustPackage rec {
   pname = "b3sum";
-  version = "0.3.8";
+  version = "1.0.0";
 
   src = fetchCrate {
     inherit version pname;
-    sha256 = "1a42kwbl886yymm3v7h6y957x5f4yi9j40jy4szg9k0iy8bsdfmh";
+    sha256 = "0p6dbldsilr1jr6r3bhhlk0507zaiyk2j266v60jbph6jc52ysvr";
   };
 
-  cargoSha256 = "0v7ric12agicppg5ax5q0vwbslw7kmxpinafvdjj5sc2ysinw1zm";
+  cargoSha256 = "1cbvn68bizy3w3668x0j2dpggkd155icv250ry1ry3zz9j44l2b2";
 
   meta = {
     description = "BLAKE3 cryptographic hash function";
     homepage = "https://github.com/BLAKE3-team/BLAKE3/";
+    changelog = "https://github.com/BLAKE3-team/BLAKE3/releases/tag/${version}";
     maintainers = with lib.maintainers; [ fpletz ivan ];
     license = with lib.licenses; [ cc0 asl20 ];
   };
