From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python310Packages.argcomplete: 2.1.1 -> 3.0.8
Date: Tue, 09 May 2023 17:34:44 +0000
Message-ID: <230911.patch.e8b39468ecf9@nixpkgs.nixlore.dev>
In-Reply-To: <230911@nixpkgs.nixlore.dev>
References: <230911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230911/commits/e8b39468ecf96bac70f3c665b26bce1b601dd156
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/kislyuk/argcomplete/blob/v3.0.8/Changes.rst
---
 pkgs/development/python-modules/argcomplete/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/argcomplete/default.nix b/pkgs/development/python-modules/argcomplete/default.nix
index 9725d8b92bd8..62445b62838f 100644
--- a/pkgs/development/python-modules/argcomplete/default.nix
+++ b/pkgs/development/python-modules/argcomplete/default.nix
@@ -7,14 +7,14 @@
 
 buildPythonPackage rec {
   pname = "argcomplete";
-  version = "2.1.1";
+  version = "3.0.8";
   format = "setuptools";
 
   disabled = pythonOlder "3.7";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-cuCDQIUtMlREWcDBmq0bSKosOpbejG5XQkVrT1OMpS8=";
+    hash = "sha256-ucqWRI4U+kWddFCkq1oiu/nO5Lp63d8D5lw5i12u6ig=";
   };
 
   postPatch = ''
