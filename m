From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] python311Packages.msgpack: 1.0.6 -> 1.0.7
Date: Thu, 21 Sep 2023 13:47:54 +0000
Message-ID: <256497.patch.54068e71ebb3@nixpkgs.nixlore.dev>
In-Reply-To: <256497@nixpkgs.nixlore.dev>
References: <256497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256497/commits/54068e71ebb343c74c4e51dd39382aa3c6b158d9
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/msgpack/msgpack-python/compare/refs/tags/v1.0.6...v1.0.7

Changelog: https://github.com/msgpack/msgpack-python/blob/v1.0.7/ChangeLog.rst
---
 pkgs/development/python-modules/msgpack/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msgpack/default.nix b/pkgs/development/python-modules/msgpack/default.nix
index 4c70742b4a21..f519ebb89c48 100644
--- a/pkgs/development/python-modules/msgpack/default.nix
+++ b/pkgs/development/python-modules/msgpack/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "msgpack";
-  version = "1.0.6";
+  version = "1.0.7";
   pyproject = true;
 
   disabled = pythonOlder "3.8";
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     owner = "msgpack";
     repo = "msgpack-python";
     rev = "refs/tags/v${version}";
-    hash = "sha256-x2/upux5CnHBoP0OjN6ffSJxOAhqDs+zWx0MeXVn8XA=";
+    hash = "sha256-ayEyvKiTYPdhy4puUjtyGIR+jsTXd2HRINaAYxQGTZM=";
   };
 
   nativeBuildInputs = [
