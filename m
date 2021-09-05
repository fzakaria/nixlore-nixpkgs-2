From: "Kira Bruneau" <kira.bruneau@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: add meta.mainProgram
Date: Sun, 05 Sep 2021 20:52:47 +0000
Message-ID: <136811.patch.8666c95a0e66@nixpkgs.nixlore.dev>
In-Reply-To: <136811@nixpkgs.nixlore.dev>
References: <136811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136811/commits/8666c95a0e66f91ba3d67d0d31e1c04c2c12035f
X-GitHub-Login: kira-bruneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index c252747c2fcf..379a50770447 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -71,5 +71,6 @@ buildGoModule rec {
     homepage = "https://grafana.com";
     maintainers = with maintainers; [ offline fpletz willibutz globin ma27 Frostman ];
     platforms = platforms.linux ++ platforms.darwin;
+    mainProgram = "grafana-server";
   };
 }
