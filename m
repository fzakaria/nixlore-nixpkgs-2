From: "Kerstin Humm" <kerstin@erictapen.name>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/11] neo4j: remove deprecated config
Date: Tue, 31 Aug 2021 15:06:30 +0000
Message-ID: <136300.patch.b823eb22fd77@nixpkgs.nixlore.dev>
In-Reply-To: <136300@nixpkgs.nixlore.dev>
References: <136300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136300/commits/b823eb22fd779d69b44879822f27af711d7b2388
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/databases/neo4j.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/databases/neo4j.nix b/nixos/modules/services/databases/neo4j.nix
index fc8bcbe634d5..4da9c553ccb4 100644
--- a/nixos/modules/services/databases/neo4j.nix
+++ b/nixos/modules/services/databases/neo4j.nix
@@ -50,7 +50,6 @@ let
    ''}
 
     # Directories (read and write)
-    dbms.directories.home=${cfg.directories.home}
     dbms.directories.data=${cfg.directories.data}
     dbms.directories.logs=${cfg.directories.home}/logs
     dbms.directories.run=${cfg.directories.home}/run
