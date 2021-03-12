From: "Milan" <milan@petabyte.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] prometheus-jitsi-exporter: remove redundant platform attribute
Date: Fri, 12 Mar 2021 10:13:57 +0000
Message-ID: <116037.patch.d939a8f20dea@nixpkgs.nixlore.dev>
In-Reply-To: <116037@nixpkgs.nixlore.dev>
References: <116037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116037/commits/d939a8f20dea9f05a49a8dd1342d16617b981fa3
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/monitoring/prometheus/jitsi-exporter.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
index 819f70382a6f..60cdf32a598e 100644
--- a/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/jitsi-exporter.nix
@@ -17,6 +17,5 @@ buildGoModule rec {
     homepage = "https://git.xsfx.dev/prometheus/jitsiexporter";
     license = licenses.mit;
     maintainers = with maintainers; [ petabyteboy ];
-    platforms = platforms.unix;
   };
 }
