From: "Maximilian Bosch" <maximilian@mbosch.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/6] prometheus-knot-exporter: fix `-unstable-` infix
Date: Fri, 05 Mar 2021 12:42:14 +0000
Message-ID: <115185.patch.43c560fc4b93@nixpkgs.nixlore.dev>
In-Reply-To: <115185@nixpkgs.nixlore.dev>
References: <115185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115185/commits/43c560fc4b933b98708de9fec2e050abd8eb98eb
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/servers/monitoring/prometheus/knot-exporter.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/monitoring/prometheus/knot-exporter.nix b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
index 32722ff55931..f1c4c60531d5 100644
--- a/pkgs/servers/monitoring/prometheus/knot-exporter.nix
+++ b/pkgs/servers/monitoring/prometheus/knot-exporter.nix
@@ -1,8 +1,8 @@
 { stdenv, fetchFromGitHub, lib, python3 }:
 
 stdenv.mkDerivation rec {
-  pname = "knot-exporter-unstable";
-  version = "2020-01-30";
+  pname = "knot-exporter";
+  version = "unstable-2020-01-30";
 
   src = fetchFromGitHub {
     owner = "ghedo";
