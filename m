From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.tempest: add missing input
Date: Sun, 12 Feb 2023 14:09:14 +0000
Message-ID: <215993.patch.5f4c88bc34ea@nixpkgs.nixlore.dev>
In-Reply-To: <215993@nixpkgs.nixlore.dev>
References: <215993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215993/commits/5f4c88bc34eabdba0d5c6254f2bc419cae183d58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/tempest/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index d0cc87812cdb..6a69a60fc5a4 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -3,6 +3,7 @@
 , buildPythonPackage
 , cliff
 , debtcollector
+, defusedxml
 , fetchPypi
 , fixtures
 , hacking
@@ -42,6 +43,7 @@ buildPythonPackage rec {
   propagatedBuildInputs = [
     cliff
     debtcollector
+    defusedxml
     fixtures
     jsonschema
     netaddr
