From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] mongodb: add note about mongosh
Date: Fri, 09 Sep 2022 19:39:35 +0000
Message-ID: <190548.patch.f2de05f59b58@nixpkgs.nixlore.dev>
In-Reply-To: <190548@nixpkgs.nixlore.dev>
References: <190548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190548/commits/f2de05f59b5871e2702d3d18ded34de966d15ab2
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `mongo` shell has been deprecated.
The official replacement is `mongosh` from pkgs.mongosh.
---
 pkgs/servers/nosql/mongodb/mongodb.nix | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/pkgs/servers/nosql/mongodb/mongodb.nix b/pkgs/servers/nosql/mongodb/mongodb.nix
index 883d65bec7bd..532ecce2402e 100644
--- a/pkgs/servers/nosql/mongodb/mongodb.nix
+++ b/pkgs/servers/nosql/mongodb/mongodb.nix
@@ -20,7 +20,8 @@
 }:
 
 # Note:
-# The command line tools are written in Go as part of a different package (mongodb-tools)
+#   The command line administrative tools are part of other packages:
+#   see pkgs.mongodb-tools and pkgs.mongosh.
 
 with lib;
 
