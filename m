From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] uivonim: unstable-2021-05-24 -> 0.29.0
Date: Wed, 16 Aug 2023 03:44:22 +0000
Message-ID: <249452.patch.c1d1f57509c6@nixpkgs.nixlore.dev>
In-Reply-To: <249452@nixpkgs.nixlore.dev>
References: <249452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249452/commits/c1d1f57509c6d67f2a0bb9e110403a4fca4d3e7f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/smolck/uivonim/compare/ac027b4575b7e1adbedde1e27e44240289eebe39...v0.29.0
---
 pkgs/applications/editors/uivonim/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/editors/uivonim/default.nix b/pkgs/applications/editors/uivonim/default.nix
index b1e323a43a6f..36d3ee4afddc 100644
--- a/pkgs/applications/editors/uivonim/default.nix
+++ b/pkgs/applications/editors/uivonim/default.nix
@@ -7,16 +7,16 @@
 
 buildNpmPackage rec {
   pname = "uivonim";
-  version = "unstable-2021-05-24";
+  version = "0.29.0";
 
   src = fetchFromGitHub {
     owner = "smolck";
     repo = pname;
-    rev = "ac027b4575b7e1adbedde1e27e44240289eebe39";
-    sha256 = "1b6k834qan8vhcdqmrs68pbvh4b59g9bx5126k5hjha6v3asd8pj";
+    rev = "v${version}";
+    hash = "sha256-TcsKjRwiCTRQLxolRuJ7nRTGxFC0V2Q8LQC5p9iXaaY=";
   };
 
-  npmDepsHash = "sha256-9oyw09DdjyAjv1IW30715kp0urf/1v754teEtDY1TaI=";
+  npmDepsHash = "sha256-jWLvsN6BCxTWn/Lc0fSz0VJIUiFNN8ptSYMeWlWsHXc=";
 
   env = {
     ELECTRON_SKIP_BINARY_DOWNLOAD = 1;
