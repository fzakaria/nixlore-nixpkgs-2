From: "Carlos Alexandro Becker" <caarlos0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] domain-exporter: add caarlos0 to maintainer list
Date: Mon, 27 Mar 2023 13:47:27 +0000
Message-ID: <223396.patch.403affdafec9@nixpkgs.nixlore.dev>
In-Reply-To: <223396@nixpkgs.nixlore.dev>
References: <223396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223396/commits/403affdafec92e24078b4b8ce9e13f8b66f31022
X-GitHub-Login: caarlos0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Carlos Alexandro Becker <caarlos0@users.noreply.github.com>
---
 pkgs/servers/monitoring/prometheus/domain-exporter.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/domain-exporter.nix b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
index fc455b92ae89..6fffc192e27d 100644
--- a/pkgs/servers/monitoring/prometheus/domain-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/domain-exporter.nix
@@ -29,6 +29,6 @@ buildGoModule rec {
     homepage = "https://github.com/caarlos0/domain_exporter";
     description = "Exports the expiration time of your domains as prometheus metrics";
     license = licenses.mit;
-    maintainers = with maintainers; [ mmilata prusnak peterhoeg ];
+    maintainers = with maintainers; [ mmilata prusnak peterhoeg caarlos0 ];
   };
 }
