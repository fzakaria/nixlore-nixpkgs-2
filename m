From: "Bryan Honof" <bryanhonof@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Grafana Mimir: Add maintainers
Date: Sun, 24 Apr 2022 12:52:55 +0000
Message-ID: <170089.patch.ac44058dc360@nixpkgs.nixlore.dev>
In-Reply-To: <170089@nixpkgs.nixlore.dev>
References: <170089@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170089/commits/ac44058dc3603adddc6d2cca2c7f6f39e094893b
X-GitHub-Login: bryanhonof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add happysalada and myself as a maintainer of the Grafana Mimir Nix
package.

Signed-off-by: Bryan Honof <bryanhonof@gmail.com>
---
 maintainers/maintainer-list.nix           | 6 ++++++
 pkgs/servers/monitoring/mimir/default.nix | 2 +-
 2 files changed, 7 insertions(+), 1 deletion(-)

diff --git a/maintainers/maintainer-list.nix b/maintainers/maintainer-list.nix
index b20b473dc679..84459fbb6414 100644
--- a/maintainers/maintainer-list.nix
+++ b/maintainers/maintainer-list.nix
@@ -14392,4 +14392,10 @@
     github = "melias122";
     githubId = 1027766;
   };
+  bryanhonof = {
+    name = "Bryan Honof";
+    email = "bryanhonof@gmail.com";
+    github = "bryanhonof";
+    githubId = 5932804;
+  };
 }
diff --git a/pkgs/servers/monitoring/mimir/default.nix b/pkgs/servers/monitoring/mimir/default.nix
index 854cc861db9f..db5c45f2fd37 100644
--- a/pkgs/servers/monitoring/mimir/default.nix
+++ b/pkgs/servers/monitoring/mimir/default.nix
@@ -29,7 +29,7 @@ buildGoModule rec {
       "Grafana Mimir provides horizontally scalable, highly available, multi-tenant, long-term storage for Prometheus. ";
     homepage = "https://github.com/grafana/mimir";
     license = licenses.agpl3Only;
-    maintainers = with maintainers; [ ];
+    maintainers = with maintainers; [ happysalada bryanhonof ];
     platforms = platforms.unix;
   };
 }
