From: "Mario Rodas" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] twspace-crawler: 1.12.1 -> 1.12.2
Date: Mon, 03 Jul 2023 23:16:24 +0000
Message-ID: <241364.patch.2d9440a46744@nixpkgs.nixlore.dev>
In-Reply-To: <241364@nixpkgs.nixlore.dev>
References: <241364@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241364/commits/2d9440a46744ee794165846bd2579d1eff52d8c5
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/HitomaruKonpaku/twspace-crawler/compare/21d305a63e7d70c5fd441ae80e4908383655508a...8d325a1c8b811c62d971bc3d43cc1553d621f836
---
 pkgs/tools/misc/twspace-crawler/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/tools/misc/twspace-crawler/default.nix b/pkgs/tools/misc/twspace-crawler/default.nix
index 1d7444fb875f..0330388128f2 100644
--- a/pkgs/tools/misc/twspace-crawler/default.nix
+++ b/pkgs/tools/misc/twspace-crawler/default.nix
@@ -2,16 +2,16 @@
 
 buildNpmPackage rec {
   pname = "twspace-crawler";
-  version = "1.12.1";
+  version = "1.12.2";
 
   src = fetchFromGitHub {
     owner = "HitomaruKonpaku";
     repo = "twspace-crawler";
-    rev = "21d305a63e7d70c5fd441ae80e4908383655508a"; # version not tagged
-    hash = "sha256-VVA3Yer+2TdDlevOfYVi3plXiZd7TA1/ijPp2WfjNPo=";
+    rev = "8d325a1c8b811c62d971bc3d43cc1553d621f836"; # version not tagged
+    hash = "sha256-iV+M+x81j+djlCsAGDIG1V+Psrl1dYIv/ZL1EHfcXVs=";
   };
 
-  npmDepsHash = "sha256-6AsHmEoKSZBjTA2JUeu9A/ZDl914yDw7ePes/GKclw8=";
+  npmDepsHash = "sha256-vzSjcsxsEXyPjPAjJWckrKS6/wi17ZOZkDk5FDY7ZeI=";
 
   meta = with lib; {
     description = "Script to monitor & download Twitter Spaces 24/7";
