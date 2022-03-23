From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 081/100] python3Packages.jaraco_itertools: switch to pep518 build
Date: Wed, 23 Mar 2022 14:04:49 +0000
Message-ID: <165452.patch.93dfcc203899@nixpkgs.nixlore.dev>
In-Reply-To: <165452@nixpkgs.nixlore.dev>
References: <165452@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165452/commits/93dfcc2038997675e9d0384b9d161dea9fbe6faf
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jaraco_itertools/default.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/pkgs/development/python-modules/jaraco_itertools/default.nix b/pkgs/development/python-modules/jaraco_itertools/default.nix
index 7c4d0d3bf12a..95d20fd7e6be 100644
--- a/pkgs/development/python-modules/jaraco_itertools/default.nix
+++ b/pkgs/development/python-modules/jaraco_itertools/default.nix
@@ -5,6 +5,7 @@
 buildPythonPackage rec {
   pname = "jaraco.itertools";
   version = "6.2.1";
+  format = "pyproject";
 
   src = fetchPypi {
     inherit pname version;
