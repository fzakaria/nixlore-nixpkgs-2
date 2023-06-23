From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] nixos/grafana: clarify that there's still a bit of time until notifiers are removed
Date: Fri, 23 Jun 2023 11:17:23 +0000
Message-ID: <239348.patch.6e6c2e653040@nixpkgs.nixlore.dev>
In-Reply-To: <239348@nixpkgs.nixlore.dev>
References: <239348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239348/commits/6e6c2e653040634bb0c5624906ea4d8bc4cacf89
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/grafana/grafana/pull/66269
---
 nixos/modules/services/monitoring/grafana.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/grafana.nix b/nixos/modules/services/monitoring/grafana.nix
index 1786b09e28af..8fe84e1206e3 100644
--- a/nixos/modules/services/monitoring/grafana.nix
+++ b/nixos/modules/services/monitoring/grafana.nix
@@ -1726,7 +1726,7 @@ in
 
         # Warn about deprecated notifiers.
         deprecatedNotifiers = optional (cfg.provision.notifiers != [ ]) ''
-          Notifiers are deprecated upstream and will be removed in Grafana 10.
+          Notifiers are deprecated upstream and will be removed in Grafana 11.
           Use `services.grafana.provision.alerting.contactPoints` instead.
         '';
 
