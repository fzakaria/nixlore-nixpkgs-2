From: "Erik Skytthe" <ers@dbc.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Change services.grafana.provision.datasources.*.type to be open
Date: Wed, 16 Jun 2021 09:16:18 +0000
Message-ID: <127064.patch.284772685928@nixpkgs.nixlore.dev>
In-Reply-To: <127064@nixpkgs.nixlore.dev>
References: <127064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127064/commits/284772685928356b167ad686988a99456f64a813
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9d4391e6c5b2f3b893cc2d18fb04c7aa94f0430a)
---
 nixos/modules/services/monitoring/grafana.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 4ebde6f9b107..5a969601ebdd 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -94,7 +94,7 @@ let
         description = "Name of the datasource. Required.";
       };
       type = mkOption {
-        type = types.enum ["graphite" "prometheus" "cloudwatch" "elasticsearch" "influxdb" "opentsdb" "mysql" "mssql" "postgres" "loki"];
+        type = types.str;
         description = "Datasource type. Required.";
       };
       access = mkOption {
