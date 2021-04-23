From: "zoedsoupe" <zoey.spessanha@outlook.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] chore: multiline string indentaton
Date: Fri, 23 Apr 2021 03:00:43 +0000
Message-ID: <120292.patch.587153dba9c3@nixpkgs.nixlore.dev>
In-Reply-To: <120292@nixpkgs.nixlore.dev>
References: <120292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120292/commits/587153dba9c30b44a525929fbbe62a6f595d5e90
X-GitHub-Login: zoedsoupe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/web/bloomrpc/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/web/bloomrpc/default.nix b/pkgs/development/web/bloomrpc/default.nix
index c3805fe2a266..94a5c3de37ad 100644
--- a/pkgs/development/web/bloomrpc/default.nix
+++ b/pkgs/development/web/bloomrpc/default.nix
@@ -31,7 +31,8 @@ in appimageTools.wrapType2 {
   meta = with lib; {
     description = "GUI Client for GRPC Services";
     longDescription = ''
-    Inspired by Postman and GraphQL Playground BloomRPC aims to provide the simplest and most efficient developer experience for exploring and querying your GRPC services.
+      Inspired by Postman and GraphQL Playground BloomRPC aims to provide the simplest
+      and most efficient developer experience for exploring and querying your GRPC services.
     '';
     homepage = "https://github.com/uw-labs/bloomrpc";
     license = licenses.lgpl3Plus;
