From: "Maxime VISONNEAU" <maxime.visonneau@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
Date: Mon, 07 Mar 2022 11:03:37 +0000
Message-ID: <163133.patch.699876830ece@nixpkgs.nixlore.dev>
In-Reply-To: <163133@nixpkgs.nixlore.dev>
References: <163133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/163133/commits/699876830ece640aa08d5dbdb56d04470b6bb5e3
X-GitHub-Login: mvisonneau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Bobby Rong <rjl931189261@126.com>
---
 .../monitoring/prometheus/gitlab-ci-pipelines-exporter.nix       | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix b/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
index 903d98f23f0e..1c24c065ed77 100644
--- a/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/gitlab-ci-pipelines-exporter.nix
@@ -24,7 +24,6 @@ buildGoModule rec {
     description = "Prometheus / OpenMetrics exporter for GitLab CI pipelines insights";
     homepage = "https://github.com/mvisonneau/gitlab-ci-pipelines-exporter";
     license = licenses.asl20;
-    platforms = platforms.unix ++ platforms.darwin;
     maintainers = with maintainers; [ mmahut mvisonneau ];
   };
 }
