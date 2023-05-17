From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixos/grafana-agent: remove deprecated option
Date: Wed, 17 May 2023 08:09:47 +0000
Message-ID: <232375.patch.e7026f86a190@nixpkgs.nixlore.dev>
In-Reply-To: <232375@nixpkgs.nixlore.dev>
References: <232375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232375/commits/e7026f86a19059c47082ca9e79711d69838d31d4
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Deprecated in version 0.21: https://github.com/grafana/agent/blob/323c1eb36d06e27c5befdee51f3c9ac06622cec7/docs/sources/static/upgrade-guide.md?plain=1#L417
---
 nixos/modules/services/monitoring/grafana-agent.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/nixos/modules/services/monitoring/grafana-agent.nix b/nixos/modules/services/monitoring/grafana-agent.nix
index a462e760f748..13604ff77c68 100644
--- a/nixos/modules/services/monitoring/grafana-agent.nix
+++ b/nixos/modules/services/monitoring/grafana-agent.nix
@@ -65,7 +65,6 @@ in
             agent.enabled = true;
             agent.scrape_integration = true;
             node_exporter.enabled = true;
-            replace_instance_label = true;
           };
         }
       '';
@@ -122,7 +121,6 @@ in
         agent.enabled = mkDefault true;
         agent.scrape_integration = mkDefault true;
         node_exporter.enabled = mkDefault true;
-        replace_instance_label = mkDefault true;
       };
     };
 
