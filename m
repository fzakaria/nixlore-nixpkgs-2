From: "lon" <114724657+longregen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fix: unused value at nginx.nix
Date: Sat, 24 Jun 2023 02:06:50 +0000
Message-ID: <239502.patch.d4686f6113fa@nixpkgs.nixlore.dev>
In-Reply-To: <239502@nixpkgs.nixlore.dev>
References: <239502@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239502/commits/d4686f6113fa1d90415285970b5f499784a61d37
X-GitHub-Login: longregen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/exporters/nginx.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
index 3158e71f0468..27faf350851a 100644
--- a/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
+++ b/nixos/modules/services/monitoring/prometheus/exporters/nginx.nix
@@ -6,7 +6,6 @@ let
   cfg = config.services.prometheus.exporters.nginx;
 in
 {
-  port = 9113;
   extraOpts = {
     scrapeUri = mkOption {
       type = types.str;
