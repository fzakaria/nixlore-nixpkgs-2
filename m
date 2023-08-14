From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python311Packages.tqdm: 4.65.0 -> 4.66.1
Date: Mon, 14 Aug 2023 20:54:55 +0000
Message-ID: <249201.patch.cd6f94009619@nixpkgs.nixlore.dev>
In-Reply-To: <249201@nixpkgs.nixlore.dev>
References: <249201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/249201/commits/cd6f94009619c53c65daeef800fd01be4e2b3b6e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/tqdm/tqdm/releases/tag/v4.66.1
---
 pkgs/development/python-modules/tqdm/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tqdm/default.nix b/pkgs/development/python-modules/tqdm/default.nix
index 30aba65f8f72..cacfe983044d 100644
--- a/pkgs/development/python-modules/tqdm/default.nix
+++ b/pkgs/development/python-modules/tqdm/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "tqdm";
-  version = "4.65.0";
-  format = "setuptools";
+  version = "4.66.1";
+  format = "pyproject";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-GHH7aKhrj7O1nKTN09zMvH5tYT7u0x9MMyUxl3uJvrU=";
+    hash = "sha256-2I5lH5242FUaYlVtPP+eMDQnTKXWbpMZfPJJDi3Lacc=";
   };
 
   nativeBuildInputs = [
