From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus-json-exporter: 0.2.0 -> 0.3.0
Date: Tue, 16 Feb 2021 11:21:39 +0000
Message-ID: <113298.patch.271fdac91ce6@nixpkgs.nixlore.dev>
In-Reply-To: <113298@nixpkgs.nixlore.dev>
References: <113298@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113298/commits/271fdac91ce6097c91ee2d5c9d13ccf7839600a9
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/monitoring/prometheus/json-exporter.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/json-exporter.nix b/pkgs/servers/monitoring/prometheus/json-exporter.nix
index 796eb065e63c..8ec26dafc0ef 100644
--- a/pkgs/servers/monitoring/prometheus/json-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/json-exporter.nix
@@ -2,16 +2,16 @@
 
 buildGoModule rec {
   pname = "prometheus-json-exporter";
-  version = "0.2.0";
+  version = "0.3.0";
 
   src = fetchFromGitHub {
     owner = "prometheus-community";
     repo = "json_exporter";
     rev = "v${version}";
-    sha256 = "1aabvd75a2223x5wnbyryigj7grw6l05jhr3g3s97b1f1hfigz6d";
+    sha256 = "sha256-6Uttw4Z1RCQ1kEFGJQc0x5NWgsLah0jZjPFiv+7hHFo=";
   };
 
-  vendorSha256 = "03kb0gklq08krl7qnvs7267siw1pkyy346b42dsk1d9gr5302wsw";
+  vendorSha256 = "sha256-9+nOy3TDBfOpApfdaSf8i64NDybU9UxY2qvjakA3Pro=";
 
   passthru.tests = { inherit (nixosTests.prometheus-exporters) json; };
 
