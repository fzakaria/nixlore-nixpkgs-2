From: "Martin Weinelt" <hexa@darmstadt.ccc.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.setuptools: 57.2.0 -> 60.5.0
Date: Tue, 18 Jan 2022 22:27:25 +0000
Message-ID: <155531.patch.eaefd935fe94@nixpkgs.nixlore.dev>
In-Reply-To: <155531@nixpkgs.nixlore.dev>
References: <155531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155531/commits/eaefd935fe94439dc0dcc9e19d51cd3273c9bbe7
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 410658a64ce368ffee73f14ef239f055e1aeff57)
---
 pkgs/development/python-modules/setuptools/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/setuptools/default.nix b/pkgs/development/python-modules/setuptools/default.nix
index e748334b5ad1..b732b8f23fdc 100644
--- a/pkgs/development/python-modules/setuptools/default.nix
+++ b/pkgs/development/python-modules/setuptools/default.nix
@@ -10,7 +10,7 @@
 
 let
   pname = "setuptools";
-  version = "57.2.0";
+  version = "60.5.0";
 
   # Create an sdist of setuptools
   sdist = stdenv.mkDerivation rec {
@@ -20,7 +20,7 @@ let
       owner = "pypa";
       repo = pname;
       rev = "v${version}";
-      sha256 = "sha256-zFmndVoATNxfvDsacY+gj5bzIbbd/8ldbsJj4qOawTA=";
+      sha256 = "sha256:027a5waawk2blrm851adzxjqd7bnmr1x3vnkdi9sz9hkn0px1bbi";
       name = "${pname}-${version}-source";
     };
 
