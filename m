From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] dbx: 0.8.8 -> 0.8.11
Date: Sun, 23 Apr 2023 08:51:00 +0000
Message-ID: <227754.patch.821628224a1b@nixpkgs.nixlore.dev>
In-Reply-To: <227754@nixpkgs.nixlore.dev>
References: <227754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227754/commits/821628224a1b2de1c3aeca002296b27dfeab5fe7
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/databrickslabs/dbx/compare/refs/tags/v0.8.8...v0.8.11

Changelog: https://github.com/databrickslabs/dbx/blob/v0.8.11/CHANGELOG.md
---
 pkgs/applications/misc/dbx/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/applications/misc/dbx/default.nix b/pkgs/applications/misc/dbx/default.nix
index 8e627af02872..3c6cb1e78f0f 100644
--- a/pkgs/applications/misc/dbx/default.nix
+++ b/pkgs/applications/misc/dbx/default.nix
@@ -6,14 +6,14 @@
 
 python3.pkgs.buildPythonApplication rec {
   pname = "dbx";
-  version = "0.8.8";
+  version = "0.8.11";
   format = "setuptools";
 
   src = fetchFromGitHub {
     owner = "databrickslabs";
     repo = "dbx";
     rev = "refs/tags/v${version}";
-    hash = "sha256-nx6fz+atlnB/KxdznnZArHpyv41cuBDQauG0irq1Zyc=";
+    hash = "sha256-dArR1z3wkGDd3Y1WHK0sLjhuaKHAcsx6cCH2rgVdUGs=";
   };
 
   postPatch = ''
@@ -36,6 +36,7 @@ python3.pkgs.buildPythonApplication rec {
     requests
     retry
     rich
+    tenacity
     typer
     watchdog
   ] ++ typer.optional-dependencies.all;
