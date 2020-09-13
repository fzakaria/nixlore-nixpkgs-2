From: "Philipp Kern" <pkern@google.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] prometheus: fix documentation string
Date: Sun, 13 Sep 2020 21:29:43 +0000
Message-ID: <97933.patch.5c48b2f1e269@nixpkgs.nixlore.dev>
In-Reply-To: <97933@nixpkgs.nixlore.dev>
References: <97933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97933/commits/5c48b2f1e2692a79aae629c0113b384c3607a722
X-GitHub-Login: pkern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 nixos/modules/services/monitoring/prometheus/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/nixos/modules/services/monitoring/prometheus/default.nix b/nixos/modules/services/monitoring/prometheus/default.nix
index 43a4115d70b0..72428957109c 100644
--- a/nixos/modules/services/monitoring/prometheus/default.nix
+++ b/nixos/modules/services/monitoring/prometheus/default.nix
@@ -546,7 +546,7 @@ in {
             job_name = "home_assistant";
             metrics_path = "/api/prometheus";
             scheme = "https";
-            bearer_token = "\${HOME_ASSISTANT_BEARER_TOKEN}";
+            bearer_token = "\''${HOME_ASSISTANT_BEARER_TOKEN}";
             [...]
           }
         </programlisting>
