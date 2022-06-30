From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/14] neo4j: add erictapen as maintainer
Date: Thu, 30 Jun 2022 13:29:12 +0000
Message-ID: <179710.patch.1ebec463e334@nixpkgs.nixlore.dev>
In-Reply-To: <179710@nixpkgs.nixlore.dev>
References: <179710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179710/commits/1ebec463e3340cd632cad9fca489ef764aef3c27
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index 5e13c1d0622d..bbda6207d996 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -647,6 +647,6 @@ in {
     };
 
   meta = {
-    maintainers = with lib.maintainers; [ patternspandemic jonringer ];
+    maintainers = with lib.maintainers; [ patternspandemic jonringer erictapen ];
   };
 }
