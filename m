From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.neo4j: add changelog to meta
Date: Thu, 01 Dec 2022 16:19:56 +0000
Message-ID: <203955.patch.49c247fe59c5@nixpkgs.nixlore.dev>
In-Reply-To: <203955@nixpkgs.nixlore.dev>
References: <203955@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203955/commits/49c247fe59c5d237e7a0a0a97d947b721868b89d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/neo4j/default.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/neo4j/default.nix b/pkgs/development/python-modules/neo4j/default.nix
index 38ad7832ee8f..589282df36c3 100644
--- a/pkgs/development/python-modules/neo4j/default.nix
+++ b/pkgs/development/python-modules/neo4j/default.nix
@@ -32,7 +32,8 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "Neo4j Bolt Driver for Python";
-    homepage = "https://github.com/neo4j/neo4j-python-driver";
+nn    homepage = "https://github.com/neo4j/neo4j-python-driver";
+    changelog = "https://github.com/neo4j/neo4j-python-driver/releases/tag/${version}";
     license = licenses.asl20;
     maintainers = with maintainers; [ fab ];
   };
