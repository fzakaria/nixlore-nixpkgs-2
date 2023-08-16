From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dmarc-metrics-exporter: 0.9.1 -> 0.9.4
Date: Wed, 16 Aug 2023 17:41:04 +0000
Message-ID: <249581.patch.5bc918b8b61b@nixpkgs.nixlore.dev>
In-Reply-To: <249581@nixpkgs.nixlore.dev>
References: <249581@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249581/commits/5bc918b8b61b903c019c0e89788f85b45d97acb9
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ChangeLog:
* https://github.com/jgosmann/dmarc-metrics-exporter/releases/tag/v0.9.2
* https://github.com/jgosmann/dmarc-metrics-exporter/releases/tag/v0.9.3
* https://github.com/jgosmann/dmarc-metrics-exporter/releases/tag/v0.9.4

(cherry picked from commit 575338ab87286e2da22eecc6d906b31536b88108)
---
 .../monitoring/prometheus/dmarc-metrics-exporter/default.nix  | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
index 95fd5135b4c1..d2d37c04a819 100644
--- a/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
+++ b/pkgs/servers/monitoring/prometheus/dmarc-metrics-exporter/default.nix
@@ -5,7 +5,7 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dmarc-metrics-exporter";
-  version = "0.9.1";
+  version = "0.9.4";
 
   disabled = python3.pythonOlder "3.8";
 
@@ -15,7 +15,7 @@ python3.pkgs.buildPythonApplication rec {
     owner = "jgosmann";
     repo = "dmarc-metrics-exporter";
     rev = "refs/tags/v${version}";
-    hash = "sha256-o22Jn2x2mFczjQTttKEfrzGBAKpXSe9JT8kIA5WGjmA=";
+    hash = "sha256-doKG191rQvUpjOb3HvkzZP9XbtQXYGFtDJIdDSFRLSU=";
   };
 
   pythonRelaxDeps = true;
