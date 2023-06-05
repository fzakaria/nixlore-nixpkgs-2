From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python311Packages.getmac: 0.9.3 -> 0.9.4
Date: Mon, 05 Jun 2023 07:16:56 +0000
Message-ID: <236035.patch.898d1c18f560@nixpkgs.nixlore.dev>
In-Reply-To: <236035@nixpkgs.nixlore.dev>
References: <236035@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/236035/commits/898d1c18f560a20c3749bcf1d7f4dea3ca745cc4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/GhostofGoes/getmac/compare/refs/tags/0.9.3...0.9.4

Changelog: https://github.com/GhostofGoes/getmac/blob/0.9.4/CHANGELOG.md
---
 pkgs/development/python-modules/getmac/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/getmac/default.nix b/pkgs/development/python-modules/getmac/default.nix
index 9ae482d86a5c..0340642417c4 100644
--- a/pkgs/development/python-modules/getmac/default.nix
+++ b/pkgs/development/python-modules/getmac/default.nix
@@ -10,7 +10,7 @@
 
 buildPythonPackage rec {
   pname = "getmac";
-  version = "0.9.3";
+  version = "0.9.4";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
@@ -19,7 +19,7 @@ buildPythonPackage rec {
     owner = "GhostofGoes";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-5g7FSdlwGeohbjOX3ErTKn83VDFtWV7fVq6zziAjCq0=";
+    hash = "sha256-B9agBmSrD3ZhqpGclZdMQNRSLSkepR6iduP1yrYz9tU=";
   };
 
   nativeCheckInputs = [
