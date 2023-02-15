From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.paramiko: 3.0.0 -> 3.3.1
Date: Wed, 15 Feb 2023 22:08:54 +0000
Message-ID: <216540.patch.f47b6829740a@nixpkgs.nixlore.dev>
In-Reply-To: <216540@nixpkgs.nixlore.dev>
References: <216540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216540/commits/f47b6829740af13bf8b1913a585894e899d2000b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/paramiko/paramiko/blob/3.3.1/sites/www/changelog.rst
---
 pkgs/development/python-modules/paramiko/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/paramiko/default.nix b/pkgs/development/python-modules/paramiko/default.nix
index dc7897601ec7..74ba481b4d0c 100644
--- a/pkgs/development/python-modules/paramiko/default.nix
+++ b/pkgs/development/python-modules/paramiko/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage rec {
   pname = "paramiko";
-  version = "3.0.0";
+  version = "3.3.1";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-/tybHdQ7wdRfZ/HOyhC8M2YFQnpG3N+N7Gv+o+31eWU=";
+    hash = "sha256-ajd3qWGshtvvN1xfW41QAUoaltD9fwVKQ7yIATSw/3c=";
   };
 
   patches = [
