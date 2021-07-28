From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] b3sum: 0.3.8 -> 1.0.0
Date: Wed, 28 Jul 2021 18:54:29 +0000
Message-ID: <131854.patch.77cff5cf7fbb@nixpkgs.nixlore.dev>
In-Reply-To: <131854@nixpkgs.nixlore.dev>
References: <131854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131854/commits/77cff5cf7fbb6d93695038b4c4484af5782167e4
X-GitHub-Login: fpletz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/security/b3sum/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/tools/security/b3sum/default.nix b/pkgs/tools/security/b3sum/default.nix
index 1d9b2f66debf..a57a6be17666 100644
--- a/pkgs/tools/security/b3sum/default.nix
+++ b/pkgs/tools/security/b3sum/default.nix
@@ -2,14 +2,14 @@
 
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
