From: "Phillip Cloud" <cloud@standard.ai>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] nixos/prometheus: add cloud to refresh_interval description
Date: Tue, 29 Dec 2020 18:17:28 +0000
Message-ID: <107895.patch.cad83fc5964e@nixpkgs.nixlore.dev>
In-Reply-To: <107895@nixpkgs.nixlore.dev>
References: <107895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107895/commits/cad83fc5964ef4fad78cc03a9c61588d1efcd11b
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index b2df0f5b79a3..367250e28133 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -591,7 +591,7 @@ let
       '';
 
       refresh_interval = mkDefOpt types.str "60s" ''
-        Refresh interval to re-read the instance list.
+        Refresh interval to re-read the cloud instance list.
       '';
 
       port = mkDefOpt types.int "80" ''
