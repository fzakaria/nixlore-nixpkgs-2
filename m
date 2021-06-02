From: "faebl" <faebl.taylor@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/24] typedb: removed trailing whitespace
Date: Wed, 02 Jun 2021 09:35:38 +0000
Message-ID: <125350.patch.80a76801db17@nixpkgs.nixlore.dev>
In-Reply-To: <125350@nixpkgs.nixlore.dev>
References: <125350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125350/commits/80a76801db17e996b9b0e0a391b36fc97eeb4e21
X-GitHub-Login: haskie-lambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/typedb/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/typedb/default.nix b/pkgs/servers/typedb/default.nix
index 1debb4e82d49..558229d012e0 100644
--- a/pkgs/servers/typedb/default.nix
+++ b/pkgs/servers/typedb/default.nix
@@ -77,7 +77,7 @@ stdenv.mkDerivation rec {
 
   dontBuild = true;
 
-  /* 
+  /*
     in preparation for the coming change of properties file parsing
     allowing for environment variable reading :
     > echo "${typedb-properties-patch}" > typedb-properties.patch
@@ -118,8 +118,8 @@ stdenv.mkDerivation rec {
   meta = with lib; {
     description = "A distributed knowledge graph, a logical database to organise large and complex networks of data as one body of knowledge";
     longDescription = ''
-      TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge. 
-      TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated 
+      TypeDB is a distributed knowledge graph: a logical database to organise large and complex networks of data as one body of knowledge.
+      TypeDB provides the knowledge engineering tools for developers to easily leverage the power of Knowledge Representation and Automated
       Reasoning when building complex systems. Ultimately, TypeDB serves as the knowledge-base foundation for intelligent systems.
     '';
     homepage = "https://www.grakn.ai/";
