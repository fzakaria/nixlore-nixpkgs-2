From: "fluepke" <fabian@luepke.email>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] Update grafana module
Date: Tue, 02 Feb 2021 20:48:42 +0000
Message-ID: <111682.patch.7b3f3c3746e7@nixpkgs.nixlore.dev>
In-Reply-To: <111682@nixpkgs.nixlore.dev>
References: <111682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111682/commits/7b3f3c3746e7a513f67b9a020a0d7ea73402cba0
X-GitHub-Login: Fluepke
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/grafana.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 45cd03d35738..0ebd0c0aa83c 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -180,6 +180,11 @@ let
         default = "";
         description = "Add dashboards to the specified folder";
       };
+      folderUid = mkOption {
+        type = types.str;
+        default = "";
+        description = "Folder UID. will be automatically generated if not specified";
+      };
       type = mkOption {
         type = types.str;
         default = "file";
