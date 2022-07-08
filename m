From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.dvc-render: 0.0.6 -> 0.0.7
Date: Fri, 08 Jul 2022 17:32:55 +0000
Message-ID: <180749.patch.bb4d58bcda60@nixpkgs.nixlore.dev>
In-Reply-To: <180749@nixpkgs.nixlore.dev>
References: <180749@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180749/commits/bb4d58bcda60e1428313138411aaab9c73c566f0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/dvc-render/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dvc-render/default.nix b/pkgs/development/python-modules/dvc-render/default.nix
index dc7792485a8c..adb19cf85029 100644
--- a/pkgs/development/python-modules/dvc-render/default.nix
+++ b/pkgs/development/python-modules/dvc-render/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage rec {
   pname = "dvc-render";
-  version = "0.0.6";
+  version = "0.0.7";
   format = "pyproject";
 
   disabled = pythonOlder "3.7";
@@ -21,7 +21,7 @@ buildPythonPackage rec {
     owner = "iterative";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-l0efiCLoOVuSYoHWYYyu8FT1yosdFl6BeogzJyNKltw=";
+    hash = "sha256-QUrXUfvxQ2XZPTWXXuYBJpzFGNb8KeqpMh47WdCQu04=";
   };
 
   SETUPTOOLS_SCM_PRETEND_VERSION = version;
