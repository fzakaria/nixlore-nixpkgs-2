From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 9.4.12 -> 9.4.13, fix CVE-2023-3128
Date: Fri, 23 Jun 2023 12:07:36 +0000
Message-ID: <239356.patch.c0831a58e265@nixpkgs.nixlore.dev>
In-Reply-To: <239356@nixpkgs.nixlore.dev>
References: <239356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239356/commits/c0831a58e265290f2658d7a063bda5c5f9c72225
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog: https://github.com/grafana/grafana/releases/tag/v9.4.13

https://grafana.com/blog/2023/06/22/grafana-security-release-for-cve-2023-3128/?pg=graf&plcmt=top-promo-banner
---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index a21d212a81b8..c9e95bf6f5d0 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "grafana";
-  version = "9.4.12";
+  version = "9.4.13";
 
   excludedPackages = [ "alert_webhook_listener" "clean-swagger" "release_publisher" "slow_proxy" "slow_proxy_mac" "macaron" "devenv" ];
 
@@ -10,12 +10,12 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "grafana";
     repo = "grafana";
-    sha256 = "sha256-qtGsqm+AOQY45SuG9XNepb9MeABNq5ROFVjEPaPlVtA=";
+    sha256 = "sha256-mNLJwIPUDIMZ0cX2A3TDkj7K7JqgnVRN9V0P62saNjQ=";
   };
 
   srcStatic = fetchurl {
     url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
-    sha256 = "sha256-fpW/faQ70OYSRZklK6RsAm7o6ouAyeKDXG6Eccwm2zs=";
+    sha256 = "sha256-x+LhZh/GM4ueC6DG7tVBgXcDYTJBDStEGrfWu71dYrg=";
   };
 
   vendorSha256 = "sha256-/Gbs/lYjNDz0brCCmsWA+ntWFNnVX8qykKiWqrMwuKQ=";
