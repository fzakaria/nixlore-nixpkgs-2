From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.commoncode: 30.0.0 -> 30.1.0
Date: Wed, 06 Apr 2022 08:27:34 +0000
Message-ID: <167498.patch.0b19e1fc8700@nixpkgs.nixlore.dev>
In-Reply-To: <167498@nixpkgs.nixlore.dev>
References: <167498@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167498/commits/0b19e1fc8700a8d91f3db02ee2a17994ab4053fa
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/commoncode/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/commoncode/default.nix b/pkgs/development/python-modules/commoncode/default.nix
index ff642c8930e5..d3fb30f6f52d 100644
--- a/pkgs/development/python-modules/commoncode/default.nix
+++ b/pkgs/development/python-modules/commoncode/default.nix
@@ -19,14 +19,14 @@
 
 buildPythonPackage rec {
   pname = "commoncode";
-  version = "30.0.0";
+  version = "30.1.0";
   format = "pyproject";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-6SeU4u6pfDuGCgCYAO5fdbWBxW9XN3WvM8j6DwUlFwM=";
+    sha256 = "sha256-Q1HRNzStkXZv3lorz7gFdmeJQJHF3zkXuu07Nt0xJBs=";
   };
 
   postPatch = ''
