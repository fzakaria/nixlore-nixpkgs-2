From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python310Packages.tempest: sort inputs alphabetically
Date: Sun, 12 Feb 2023 14:09:12 +0000
Message-ID: <215993.patch.71021d7b9d01@nixpkgs.nixlore.dev>
In-Reply-To: <215993@nixpkgs.nixlore.dev>
References: <215993@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215993/commits/71021d7b9d010c62f53fc8768c82f4d0097ba600
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tempest/default.nix        | 44 +++++++++----------
 1 file changed, 22 insertions(+), 22 deletions(-)

diff --git a/pkgs/development/python-modules/tempest/default.nix b/pkgs/development/python-modules/tempest/default.nix
index 7198620b8ff0..4d4cf5996955 100644
--- a/pkgs/development/python-modules/tempest/default.nix
+++ b/pkgs/development/python-modules/tempest/default.nix
@@ -1,29 +1,29 @@
 { lib
+, bash
 , buildPythonPackage
-, fetchPypi
-, pbr
 , cliff
+, debtcollector
+, fetchPypi
+, fixtures
+, hacking
 , jsonschema
-, testtools
-, paramiko
 , netaddr
 , oslo-concurrency
 , oslo-config
 , oslo-log
-, stestr
 , oslo-serialization
 , oslo-utils
-, fixtures
+, oslotest
+, paramiko
+, pbr
+, prettytable
+, python
 , pyyaml
-, subunit
+, stestr
 , stevedore
-, prettytable
+, subunit
+, testtools
 , urllib3
-, debtcollector
-, hacking
-, oslotest
-, bash
-, python
 }:
 
 buildPythonPackage rec {
@@ -36,31 +36,31 @@ buildPythonPackage rec {
   };
 
   propagatedBuildInputs = [
-    pbr
     cliff
+    debtcollector
+    fixtures
     jsonschema
-    testtools
-    paramiko
     netaddr
     oslo-concurrency
     oslo-config
     oslo-log
-    stestr
     oslo-serialization
     oslo-utils
-    fixtures
+    paramiko
+    pbr
+    prettytable
     pyyaml
-    subunit
+    stestr
     stevedore
-    prettytable
+    subunit
+    testtools
     urllib3
-    debtcollector
   ];
 
   nativeCheckInputs = [
-    stestr
     hacking
     oslotest
+    stestr
   ];
 
   checkPhase = ''
