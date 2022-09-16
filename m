From: "Amanda Cameron" <amandagcameron+git@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
Date: Fri, 16 Sep 2022 18:37:53 +0000
Message-ID: <191539.patch.4c1ba669282c@nixpkgs.nixlore.dev>
In-Reply-To: <191539@nixpkgs.nixlore.dev>
References: <191539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191539/commits/4c1ba669282c5e485a6046203a462211d1c95de7
X-GitHub-Login: AmandaCameron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apply suggested formatting

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 .../services/monitoring/prometheus/exporters/pihole.nix       | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
index b2e65a123a2a..127c16afb02c 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/pihole.nix
@@ -9,9 +9,7 @@ in
   port = 9617;
   imports = [
     # removed option 'services.prometheus.exporters.pihole.interval'
-    (mkRemovedOptionModule [ "interval" ] ''
-      As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.
-    '')
+    (mkRemovedOptionModule [ "interval" ] "As of prometheus-pihole-exporter 0.3.0 this option no-longer exists.")
      ({ options.warnings = options.warnings; options.assertions = options.assertions; })
   ];
   extraOpts = {
