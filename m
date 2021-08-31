From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] nixos/neo4j: increase memorySize in NixOS test
Date: Tue, 31 Aug 2021 15:06:26 +0000
Message-ID: <136300.patch.fa2b26da05af@nixpkgs.nixlore.dev>
In-Reply-To: <136300@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300/commits/fa2b26da05af4e890531818e1d0f2e09d121bf87
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/tests/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/tests/neo4j.nix b/nixos/tests/neo4j.nix
index ca60f6cd8931..1eef7b545b7e 100644
--- a/nixos/tests/neo4j.nix
+++ b/nixos/tests/neo4j.nix
@@ -6,7 +6,7 @@ import ./make-test-python.nix {
       { ... }:
 
       {
-	# virtualisation.memorySize = 4096;
+	virtualisation.memorySize = 4096;
 	virtualisation.diskSize = 1024;
 
         services.neo4j.enable = true;
