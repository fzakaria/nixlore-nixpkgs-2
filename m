From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python311Packages.dvc-studio-client: 0.11.0 -> 0.12.0
Date: Mon, 07 Aug 2023 06:21:39 +0000
Message-ID: <247667.patch.efc2219d1000@nixpkgs.nixlore.dev>
In-Reply-To: <247667@nixpkgs.nixlore.dev>
References: <247667@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247667/commits/efc2219d1000e54917f8e89709f06bb05ade7124
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/iterative/dvc-studio-client/compare/refs/tags/0.11.0...0.12.0

Changelog: https://github.com/iterative/dvc-studio-client/releases/tag/0.12.0
---
 pkgs/development/python-modules/dvc-studio-client/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-studio-client/default.nix b/pkgs/development/python-modules/dvc-studio-client/default.nix
index 5be66325f5a6..95de44f10a26 100644
--- a/pkgs/development/python-modules/dvc-studio-client/default.nix
+++ b/pkgs/development/python-modules/dvc-studio-client/default.nix
@@ -11,7 +11,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-studio-client";
-  version = "0.11.0";
+  version = "0.12.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.8";
@@ -20,7 +20,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-bjwIle7O/qwwhhK+wa2/36EO/F1kjsORJjGyASypwVE=";
+    hash = "sha256-Y2SMcz7aaYH1k4ieLwEijBkf6AMbCltsXBocafIVMcM=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
