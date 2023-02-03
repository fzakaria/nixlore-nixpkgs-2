From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python311Packages.ossfs: 2021.8.0 -> 2023.1.0
Date: Fri, 03 Feb 2023 15:16:01 +0000
Message-ID: <214378.patch.160a3278d8d1@nixpkgs.nixlore.dev>
In-Reply-To: <214378@nixpkgs.nixlore.dev>
References: <214378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214378/commits/160a3278d8d1b39fa6f8b16997ee5da5eec81ce9
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/fsspec/ossfs/releases/tag/2023.1.0
---
 pkgs/development/python-modules/ossfs/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ossfs/default.nix b/pkgs/development/python-modules/ossfs/default.nix
index ac5fd7276e68..f78ed6dd5adf 100644
--- a/pkgs/development/python-modules/ossfs/default.nix
+++ b/pkgs/development/python-modules/ossfs/default.nix
@@ -10,8 +10,8 @@
 
 buildPythonPackage rec {
   pname = "ossfs";
-  version = "2021.8.0";
-  format = "setuptools";
+  version = "2023.1.0";
+  format = "pyproject";
 
   disabled = pythonOlder "3.8";
 
