From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.prometheus-flask-exporter: 0.20.3 -> 0.22.4
Date: Fri, 28 Apr 2023 09:28:39 +0000
Message-ID: <228705.patch.ad87bf2ac84d@nixpkgs.nixlore.dev>
In-Reply-To: <228705@nixpkgs.nixlore.dev>
References: <228705@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/228705/commits/ad87bf2ac84dde2fd2bf89bc41abb0c26d0cfaee
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rycus86/prometheus_flask_exporter/compare/0.20.3...0.22.4
---
 .../python-modules/prometheus-flask-exporter/default.nix      | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
index ac50bf781c0f..4b845b3789be 100644
--- a/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
+++ b/pkgs/development/python-modules/prometheus-flask-exporter/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "prometheus-flask-exporter";
-  version = "0.20.3";
+  version = "0.22.4";
 
   src = fetchFromGitHub {
     owner = "rycus86";
     repo = "prometheus_flask_exporter";
     rev = version;
-    hash = "sha256-l9Iw9fvXQMXzq1y/4Dml8uLPJWyqX6SDIXptJVw3cVQ=";
+    hash = "sha256-GAQ80J7at8Apqu+DUMN3+rLi/lrNv5Y7w/DKpUN2iu8=";
   };
 
   propagatedBuildInputs = [ flask prometheus-client ];
