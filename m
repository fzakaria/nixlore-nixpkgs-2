From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.jupyter-server-fileid: 0.8.0 -> 0.9.0
Date: Thu, 13 Apr 2023 01:36:53 +0000
Message-ID: <225957.patch.ac0645a8cac1@nixpkgs.nixlore.dev>
In-Reply-To: <225957@nixpkgs.nixlore.dev>
References: <225957@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225957/commits/ac0645a8cac1473a543f75d0c4ef128a55a1fcf7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/jupyter-server/jupyter_server_fileid/compare/refs/tags/v0.8.0...v0.9.0

Changelog: https://github.com/jupyter-server/jupyter_server_fileid/blob/refs/tags/v0.9.0/CHANGELOG.md
---
 .../python-modules/jupyter-server-fileid/default.nix          | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyter-server-fileid/default.nix b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
index 2846b00ddb4e..4ef40134152d 100644
--- a/pkgs/development/python-modules/jupyter-server-fileid/default.nix
+++ b/pkgs/development/python-modules/jupyter-server-fileid/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "jupyter-server-fileid";
-  version = "0.8.0";
+  version = "0.9.0";
 
   disables = pythonOlder "3.7";
 
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "jupyter-server";
     repo = "jupyter_server_fileid";
     rev = "refs/tags/v${version}";
-    hash = "sha256-gJ+OM2b4JrdBObPnltqCWGK3e5p3K2XcoUohej3nDIM=";
+    hash = "sha256-3dwj8GV0FmbhSsC2uWOLcU5ofrvBBGJ/2F/noFh4RCU=";
   };
 
   nativeBuildInputs = [
