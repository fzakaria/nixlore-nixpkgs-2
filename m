From: "John Soo" <john.soo@arista.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/24] arangodb: remove enableParallelBuilding
Date: Wed, 05 Oct 2022 23:46:41 +0000
Message-ID: <194670.patch.0da384e7aca3@nixpkgs.nixlore.dev>
In-Reply-To: <194670@nixpkgs.nixlore.dev>
References: <194670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194670/commits/0da384e7aca3697b7049aaa00b751d8c8c055da9
X-GitHub-Login: jsoo1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It is unused.
---
 pkgs/servers/nosql/arangodb/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/servers/nosql/arangodb/default.nix b/pkgs/servers/nosql/arangodb/default.nix
index 4b253624a238..3d8aed017ed3 100644
--- a/pkgs/servers/nosql/arangodb/default.nix
+++ b/pkgs/servers/nosql/arangodb/default.nix
@@ -47,8 +47,6 @@ gcc10Stdenv.mkDerivation rec {
     "-DASM_OPTIMIZATIONS=${if gcc10Stdenv.hostPlatform.sse4_2Support then "ON" else "OFF"}"
   ];
 
-  enableParallelBuilding = true;
-
   meta = with lib; {
     homepage = "https://www.arangodb.com";
     description = "A native multi-model database with flexible data models for documents, graphs, and key-values";
