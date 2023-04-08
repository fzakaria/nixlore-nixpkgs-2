From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.deepdiff: Add python-dateutil to checkInputs
Date: Sat, 08 Apr 2023 15:45:11 +0000
Message-ID: <225307.patch.b87655eb5f00@nixpkgs.nixlore.dev>
In-Reply-To: <225307@nixpkgs.nixlore.dev>
References: <225307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225307/commits/b87655eb5f00e55a59aa3869f913153a764d977f
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Was previously propagated through clevercsv.
---
 pkgs/development/python-modules/deepdiff/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/deepdiff/default.nix b/pkgs/development/python-modules/deepdiff/default.nix
index f5ea937a4f15..df8f1420ea4d 100644
--- a/pkgs/development/python-modules/deepdiff/default.nix
+++ b/pkgs/development/python-modules/deepdiff/default.nix
@@ -8,6 +8,7 @@
 , jsonpickle
 , numpy
 , pytestCheckHook
+, python-dateutil
 , pyyaml
 , toml
 , pythonOlder
@@ -50,6 +51,7 @@ buildPythonPackage rec {
     jsonpickle
     numpy
     pytestCheckHook
+    python-dateutil
   ] ++ passthru.optional-dependencies.cli;
 
   pythonImportsCheck = [
