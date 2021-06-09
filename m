From: =?utf-8?q?=E8=9B=87=E5=B4=A9=E4=B9=83=E9=9F=B3?= <jakuzure@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: updated license to AGPLv3
Date: Wed, 09 Jun 2021 20:42:20 +0000
Message-ID: <126399.patch.1c297849784f@nixpkgs.nixlore.dev>
In-Reply-To: <126399@nixpkgs.nixlore.dev>
References: <126399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126399/commits/1c297849784f969e1654d76ab12b4bce7b01f152
X-GitHub-Login: jakuzure
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See: https://github.com/grafana/grafana/commit/8db3eb90ae8c20e1a2bbbad300e0683def9bf8fb
---
 pkgs/servers/monitoring/grafana/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index 24bb3633caea..c2d18ae23965 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -48,7 +48,7 @@ buildGoModule rec {
 
   meta = with lib; {
     description = "Gorgeous metric viz, dashboards & editors for Graphite, InfluxDB & OpenTSDB";
-    license = licenses.asl20;
+    license = licenses.agpl3;
     homepage = "https://grafana.com";
     maintainers = with maintainers; [ offline fpletz willibutz globin ma27 Frostman ];
     platforms = platforms.linux;
