From: "Timothy Stott" <stott.timothy@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] telegraf: add timstott as maintainer
Date: Sun, 10 Jan 2021 10:21:12 +0000
Message-ID: <108930.patch.db3b9282babf@nixpkgs.nixlore.dev>
In-Reply-To: <108930@nixpkgs.nixlore.dev>
References: <108930@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108930/commits/db3b9282babf8168bb2d90c46f348526851d3272
X-GitHub-Login: timstott
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/telegraf/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/servers/monitoring/telegraf/default.nix b/pkgs/servers/monitoring/telegraf/default.nix
index a6a2e83cfbb6..76acc2822f40 100644
--- a/pkgs/servers/monitoring/telegraf/default.nix
+++ b/pkgs/servers/monitoring/telegraf/default.nix
@@ -27,6 +27,6 @@ buildGoModule rec {
     description = "The plugin-driven server agent for collecting & reporting metrics";
     license = licenses.mit;
     homepage = "https://www.influxdata.com/time-series-platform/telegraf/";
-    maintainers = with maintainers; [ mic92 roblabla foxit64 ];
+    maintainers = with maintainers; [ mic92 roblabla timstott foxit64 ];
   };
 }
