From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/14] neo4j: remove deprecated config
Date: Thu, 30 Jun 2022 13:29:13 +0000
Message-ID: <179710.patch.d53ccceba622@nixpkgs.nixlore.dev>
In-Reply-To: <179710@nixpkgs.nixlore.dev>
References: <179710@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179710/commits/d53ccceba622bc1cbffeb5250bc70b0c9c843452
X-GitHub-Login: luna-spirito
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index bbda6207d996..e9bdd146df40 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -51,7 +51,6 @@ let
    ''}
 
     # Directories (read and write)
-    dbms.directories.home=${cfg.directories.home}
     dbms.directories.data=${cfg.directories.data}
     dbms.directories.logs=${cfg.directories.home}/logs
     dbms.directories.run=${cfg.directories.home}/run
