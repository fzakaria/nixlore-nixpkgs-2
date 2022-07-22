From: "Florian Brandes" <florian.brandes@posteo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.reorder-python-imports: 3.8.1 -> 3.8.5
Date: Fri, 22 Jul 2022 22:55:25 +0000
Message-ID: <182516.patch.24a9b1154e78@nixpkgs.nixlore.dev>
In-Reply-To: <182516@nixpkgs.nixlore.dev>
References: <182516@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182516/commits/24a9b1154e78fc2854c6959584a54ddcd08cd520
X-GitHub-Login: rtimush
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Florian Brandes <florian.brandes@posteo.de>
---
 .../python-modules/reorder-python-imports/default.nix       | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/reorder-python-imports/default.nix b/pkgs/development/python-modules/reorder-python-imports/default.nix
index 795a3168c82f..d238ea39947f 100644
--- a/pkgs/development/python-modules/reorder-python-imports/default.nix
+++ b/pkgs/development/python-modules/reorder-python-imports/default.nix
@@ -2,21 +2,19 @@
 , buildPythonPackage
 , fetchFromGitHub
 , pytestCheckHook
-, pythonOlder
 , aspy-refactor-imports
 , classify-imports
 }:
 
 buildPythonPackage rec {
   pname = "reorder-python-imports";
-  version = "3.8.1";
-  disabled = pythonOlder "3.7";
+  version = "3.8.5";
 
   src = fetchFromGitHub {
     owner = "asottile";
     repo = "reorder_python_imports";
     rev = "v${version}";
-    hash = "sha256-CLC9dfNSYqEBZB2fP34jpA/4cxm0HZzjo/e7Yn8XPFc=";
+    hash = "sha256-p/yhvPd2U5QSGBJFUjdy1Nmt83p8JGm2f0qKiXSjN30=";
   };
 
   propagatedBuildInputs = [
