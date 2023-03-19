From: "Mats" <mats@mats.sh>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pywebview: add bottle to dependencies
Date: Sun, 19 Mar 2023 22:20:19 +0000
Message-ID: <222097.patch.caf91510609f@nixpkgs.nixlore.dev>
In-Reply-To: <222097@nixpkgs.nixlore.dev>
References: <222097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222097/commits/caf91510609fc82a239c91bb153ae6f98fd9d4f7
X-GitHub-Login: Myaats
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pywebview/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/pywebview/default.nix b/pkgs/development/python-modules/pywebview/default.nix
index d4bbe0b590e9..913b116c29ec 100644
--- a/pkgs/development/python-modules/pywebview/default.nix
+++ b/pkgs/development/python-modules/pywebview/default.nix
@@ -1,6 +1,7 @@
 { lib
 , buildPythonPackage
 , fetchFromGitHub
+, bottle
 , importlib-resources
 , proxy_tools
 , pygobject3
@@ -32,6 +33,7 @@ buildPythonPackage rec {
   ];
 
   propagatedBuildInputs = [
+    bottle
     pyqtwebengine
     proxy_tools
     six
