From: "Robert Scott" <code@humanleg.org.uk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] grafana: 8.5.14 -> 8.5.15
Date: Sun, 13 Nov 2022 20:12:01 +0000
Message-ID: <201066.patch.505cc35f6498@nixpkgs.nixlore.dev>
In-Reply-To: <201066@nixpkgs.nixlore.dev>
References: <201066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201066/commits/505cc35f6498bffc9a28730bbdd4f01fa0e773c3
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/grafana/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/grafana/default.nix b/pkgs/servers/monitoring/grafana/default.nix
index b23e81b9fafa..4df39e0294e9 100644
--- a/pkgs/servers/monitoring/grafana/default.nix
+++ b/pkgs/servers/monitoring/grafana/default.nix
@@ -2,7 +2,7 @@
 
 buildGoModule rec {
   pname = "grafana";
-  version = "8.5.14";
+  version = "8.5.15";
 
   excludedPackages = [ "alert_webhook_listener" "clean-swagger" "release_publisher" "slow_proxy" "slow_proxy_mac" "macaron" ];
 
@@ -10,12 +10,12 @@ buildGoModule rec {
     rev = "v${version}";
     owner = "grafana";
     repo = "grafana";
-    sha256 = "sha256-SU+jv3r0ZMs2QSvgogydwHt3A0pcErC0nf0u87Gmdn4=";
+    sha256 = "sha256-LU7OQpuzHm80zCMXv4P4TZ0mwVNZ74O7owZVgfyjs78=";
   };
 
   srcStatic = fetchurl {
     url = "https://dl.grafana.com/oss/release/grafana-${version}.linux-amd64.tar.gz";
-    sha256 = "sha256-onaw8pXQd9OUb0Xq4sN5X5Jz/5YBcI9fsg6h6q7APGs=";
+    sha256 = "sha256-mOrDW32oypt078/Wq1GaAbwU0iIrLPimy9RSDMCl+Ys=";
   };
 
   vendorSha256 = "sha256-1RkREaHlsqIgCp0EeDTF7/UjxRKpwgyLsmxfoSK7S6c=";
