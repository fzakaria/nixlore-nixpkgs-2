From: "Sarah Brofeldt" <sarah@qtr.dk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-redis-exporter: add eskytthe to maintainers
Date: Wed, 17 Jun 2020 09:26:32 +0000
Message-ID: <90662.patch.ac3a50122bb3@nixpkgs.nixlore.dev>
In-Reply-To: <90662@nixpkgs.nixlore.dev>
References: <90662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90662/commits/ac3a50122bb33ee72a0a243673bf2c619ec86486
X-GitHub-Login: srhb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/redis-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/redis-exporter.nix b/pkgs/servers/monitoring/prometheus/redis-exporter.nix
index 13172bdde0df..ea15fecc8ef0 100644
--- a/pkgs/servers/monitoring/prometheus/redis-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/redis-exporter.nix
@@ -26,7 +26,7 @@ buildGoPackage rec {
     description = "Prometheus exporter for Redis metrics";
     inherit (src.meta) homepage;
     license = licenses.mit;
-    maintainers = with maintainers; [ srhb ];
+    maintainers = with maintainers; [ eskytthe srhb ];
     platforms = platforms.unix;
   };
 }
