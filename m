From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] black: 22.3.0 -> 22.6.0
Date: Tue, 28 Jun 2022 15:52:12 +0000
Message-ID: <179455.patch.065eee5e2f6a@nixpkgs.nixlore.dev>
In-Reply-To: <179455@nixpkgs.nixlore.dev>
References: <179455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179455/commits/065eee5e2f6a94dd293cc9346c899c88a315ed2b
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/black/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/black/default.nix b/pkgs/development/python-modules/black/default.nix
index ea5cd735577e..61a93bf98655 100644
--- a/pkgs/development/python-modules/black/default.nix
+++ b/pkgs/development/python-modules/black/default.nix
@@ -9,7 +9,6 @@
 , aiohttp-cors
 , click
 , colorama
-, dataclasses
 , mypy-extensions
 , pathspec
 , parameterized
@@ -23,13 +22,13 @@
 
 buildPythonPackage rec {
   pname = "black";
-  version = "22.3.0";
+  version = "22.6.0";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-NQILiIbAIs7ZKCtRtah1ttGrDDh7MaBluE23wzCFynk=";
+    hash = "sha256-bG054ortN5rsQNocZUNMd9deZbtZoeHCg95UX7Tnxsk=";
   };
 
   nativeBuildInputs = [ setuptools-scm ];
