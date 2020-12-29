From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] nixos/prometheus: remove unnecessary whitespace
Date: Tue, 29 Dec 2020 18:17:31 +0000
Message-ID: <107895.patch.cbe4de90affd@nixpkgs.nixlore.dev>
In-Reply-To: <107895@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895/commits/cbe4de90affd773071d5a517d2a23aea6b7c1810
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index dc8347fbc970..9103a6f932db 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -568,7 +568,7 @@ let
       # Use `mkOption` instead of `mkOpt` for project and zone because they are
       # required configuration values for `gce_sd_config`.
       project = mkOption {
-        type =  types.str;
+        type = types.str;
         description = ''
           The GCP Project.
         '';
