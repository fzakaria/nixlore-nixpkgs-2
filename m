From: "matdsoupe" <matheus_pessanha2001@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/11] fix: remove unused attributes
Date: Fri, 23 Apr 2021 03:00:38 +0000
Message-ID: <120292.patch.2955d7c1816b@nixpkgs.nixlore.dev>
In-Reply-To: <120292@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292/commits/2955d7c1816b6265821bf461cce1b696a1e77c65
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bloomrpc/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
index f84ed644c257..6675e86b66c3 100644
--- a/pkgs/development/web/bloomrpc/default.nix
+++ b/pkgs/development/web/bloomrpc/default.nix
@@ -3,7 +3,6 @@
 let
   pname = "bloomrpc";
   version = "1.5.3";
-  name = "${pname}-${version}";
 
   src = fetchurl {
     url = "https://github.com/uw-labs/${pname}/releases/download/${version}/BloomRPC-${version}.AppImage";
@@ -30,7 +29,7 @@ in appimageTools.wrapType2 {
   '';
 
   meta = with lib; {
-    description = "Inspired by Postman and GraphQL Playground
+    longDescription = "Inspired by Postman and GraphQL Playground
 BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.";
     homepage = "https://github.com/uw-labs/bloomrpc";
     license = licenses.lgpl3Plus;
