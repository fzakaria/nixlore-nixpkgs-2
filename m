From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.msldap: 0.3.40 -> 0.4.1
Date: Sun, 18 Sep 2022 10:52:58 +0000
Message-ID: <191780.patch.a437d813d76d@nixpkgs.nixlore.dev>
In-Reply-To: <191780@nixpkgs.nixlore.dev>
References: <191780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191780/commits/a437d813d76d7e2c7114453eda364929d9515102
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/msldap/default.nix | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/msldap/default.nix b/pkgs/development/python-modules/msldap/default.nix
index 0c0eecbac12f..64f8e2e7ecaf 100644
--- a/pkgs/development/python-modules/msldap/default.nix
+++ b/pkgs/development/python-modules/msldap/default.nix
@@ -2,6 +2,7 @@
 , buildPythonPackage
 , fetchPypi
 , asn1crypto
+, asyauth
 , asysocks
 , minikerberos
 , prompt-toolkit
@@ -13,18 +14,19 @@
 
 buildPythonPackage rec {
   pname = "msldap";
-  version = "0.3.40";
+  version = "0.4.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-4sIqbjlrTX1l1zhj7URhISDo4lcP+JW1Qh3fajUAhbs=";
+    hash = "sha256-+zfFCWtqIrK0tQNJ+noilvvXO6y1umWoNQ2TvhDosls=";
   };
 
   propagatedBuildInputs = [
     asn1crypto
+    asyauth
     asysocks
     minikerberos
     prompt-toolkit
