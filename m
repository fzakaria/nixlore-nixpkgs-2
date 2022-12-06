From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.billiard: 4.0.0 -> 4.0.1
Date: Tue, 06 Dec 2022 09:01:59 +0000
Message-ID: <204754.patch.1417b0d0d421@nixpkgs.nixlore.dev>
In-Reply-To: <204754@nixpkgs.nixlore.dev>
References: <204754@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204754/commits/1417b0d0d421f1249ab3e447e4e20397f5507fba
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/celery/billiard/blob/v4.0.1/CHANGES.txt
---
 pkgs/development/python-modules/billiard/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/billiard/default.nix b/pkgs/development/python-modules/billiard/default.nix
index 213ac3de778b..24eb75bf7848 100644
--- a/pkgs/development/python-modules/billiard/default.nix
+++ b/pkgs/development/python-modules/billiard/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage rec {
   pname = "billiard";
-  version = "4.0.0";
+  version = "4.0.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NE2aHX063fFx6yxZbJ6Y0e/4Gw4D8fk5iTmjUYyiY6k=";
+    hash = "sha256-c02V0S9cHb5iVmBudRte6+xm5sMDh0FdqvAbrsGryaA=";
   };
 
   checkInputs = [
