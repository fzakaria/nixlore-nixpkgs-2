From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] python3Package.mergedb: add setuptools
Date: Mon, 04 Apr 2022 21:04:32 +0000
Message-ID: <167236.patch.f0b94551bc08@nixpkgs.nixlore.dev>
In-Reply-To: <167236@nixpkgs.nixlore.dev>
References: <167236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/167236/commits/f0b94551bc083b97559357b17cd49b0a151c8a18
X-GitHub-Login: graysonhead
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mergedb/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/mergedb/default.nix b/pkgs/development/python-modules/mergedb/default.nix
index db8e8f0c088c..b31d4ddf1928 100644
--- a/pkgs/development/python-modules/mergedb/default.nix
+++ b/pkgs/development/python-modules/mergedb/default.nix
@@ -6,6 +6,7 @@
 , pytestCheckHook
 , pythonOlder
 , pyyaml
+, setuptools
 , setuptools-scm
 }:
 
@@ -29,6 +30,7 @@ buildPythonPackage rec {
     pyyaml
     colorama
     jinja2
+    setuptools
   ];
 
   checkInputs = [
