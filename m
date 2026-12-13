From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.pyopenssl: 26.4.0 -> 26.5.1
Date: Sun, 13 Dec 2026 21:29:51 +0000
Message-ID: <602053.patch.6d3bc6100af3@nixpkgs.nixlore.dev>
In-Reply-To: <602053@nixpkgs.nixlore.dev>
References: <602053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602053/commits/6d3bc6100af38584c4f5ae4746d38dd77058b5a1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pyca/pyopenssl/compare/26.4.0...26.5.1

Changelog: https://github.com/pyca/pyopenssl/blob/26.5.1/CHANGELOG.rst
---
 pkgs/development/python-modules/pyopenssl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyopenssl/default.nix b/pkgs/development/python-modules/pyopenssl/default.nix
index d5ea67b40864..ad6fa7f34498 100644
--- a/pkgs/development/python-modules/pyopenssl/default.nix
+++ b/pkgs/development/python-modules/pyopenssl/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage rec {
   pname = "pyopenssl";
-  version = "26.4.0";
+  version = "26.5.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pyca";
     repo = "pyopenssl";
     tag = version;
-    hash = "sha256-ZWlY/dnOs5bDt7VSM6Juyr/I34WHSu2UemvzGmrDfio=";
+    hash = "sha256-hVlVeNZD8V6hJTJ4JPhIKZHr5x73PcPHBzL8g5yb6FE=";
   };
 
   outputs = [
