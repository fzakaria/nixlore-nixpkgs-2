From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] mariadb-connector-c: 3.2.3 -> 3.2.5
Date: Fri, 21 Jan 2022 01:41:10 +0000
Message-ID: <155991.patch.db051013edf1@nixpkgs.nixlore.dev>
In-Reply-To: <155991@nixpkgs.nixlore.dev>
References: <155991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155991/commits/db051013edf143dd6cc37422e9e01ab069424561
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://mariadb.com/kb/en/mariadb-connector-c-324-release-notes/
https://kb-mirror.mariadb.com/kb/en/mariadb-connector-c-325-release-notes/
---
 pkgs/servers/sql/mariadb/connector-c/3_2.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/sql/mariadb/connector-c/3_2.nix b/pkgs/servers/sql/mariadb/connector-c/3_2.nix
index 8b1c8b04bdce..1e9884eb7333 100644
--- a/pkgs/servers/sql/mariadb/connector-c/3_2.nix
+++ b/pkgs/servers/sql/mariadb/connector-c/3_2.nix
@@ -1,6 +1,6 @@
 { callPackage, ... } @ args:
 
 callPackage ./. (args // {
-  version = "3.2.3";
-  sha256 = "1x1i4ck4c3sgkw083v02zk3rbkm5h0x1vl4m58j95q1qcijkiamn";
+  version = "3.2.5";
+  sha256 = "0w0fimdiiqrrm012iflz8l4rnafryq7y0qqijzxn7nwzxhm9jsr9";
 })
