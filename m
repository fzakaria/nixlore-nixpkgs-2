From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python310Packages.py_stringmatching: add pythonImportsCheck
Date: Fri, 03 Mar 2023 15:37:14 +0000
Message-ID: <219375.patch.1fe9600d6fd2@nixpkgs.nixlore.dev>
In-Reply-To: <219375@nixpkgs.nixlore.dev>
References: <219375@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219375/commits/1fe9600d6fd22031ed5c576640ef0c257918eb93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/py_stringmatching/default.nix | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/pkgs/development/python-modules/py_stringmatching/default.nix b/pkgs/development/python-modules/py_stringmatching/default.nix
index 42f4b8eb9ab3..9479fbe9c814 100644
--- a/pkgs/development/python-modules/py_stringmatching/default.nix
+++ b/pkgs/development/python-modules/py_stringmatching/default.nix
@@ -23,6 +23,10 @@ buildPythonPackage rec {
 
   propagatedBuildInputs = [ numpy six ];
 
+  pythonImportsCheck = [
+    "py_stringmatching"
+  ];
+
   meta = with lib; {
     description = "Python string matching library including string tokenizers and string similarity measures";
     homepage = "https://github.com/anhaidgroup/py_stringmatching";
