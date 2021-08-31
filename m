From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/11] neo4j: add erictapen as maintainer
Date: Tue, 31 Aug 2021 15:06:29 +0000
Message-ID: <136300.patch.1eaf89db16e6@nixpkgs.nixlore.dev>
In-Reply-To: <136300@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300/commits/1eaf89db16e638e27aa7bdccff5cbb97619b4b20
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index ac9b6d5d32d6..fc8bcbe634d5 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -652,6 +652,6 @@ in {
     };
 
   meta = {
-    maintainers = with lib.maintainers; [ patternspandemic jonringer ];
+    maintainers = with lib.maintainers; [ patternspandemic jonringer erictapen ];
   };
 }
