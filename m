From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python310Packages.k5test: 0.10.1 -> 0.10.3
Date: Tue, 22 Nov 2022 21:49:31 +0000
Message-ID: <202430.patch.0d3acf14c099@nixpkgs.nixlore.dev>
In-Reply-To: <202430@nixpkgs.nixlore.dev>
References: <202430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/202430/commits/0d3acf14c0998807950a2d57945b8b537ffcca6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/pythongssapi/k5test/releases/tag/v{version}
---
 pkgs/development/python-modules/k5test/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/k5test/default.nix b/pkgs/development/python-modules/k5test/default.nix
index d0d385095f4a..e85dc5c9f6f2 100644
--- a/pkgs/development/python-modules/k5test/default.nix
+++ b/pkgs/development/python-modules/k5test/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage rec {
   pname = "k5test";
-  version = "0.10.1";
+  version = "0.10.3";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "2c9181133f3d52c8e29a5ba970b668273c08f855e5da834aaee2ea9efeb6b069";
+    sha256 = "sha256-nJ3uvK1joxXoGDPUXp/RK/IBZmQ7iry5/29NaxhMVx8=";
   };
 
   patches = [
