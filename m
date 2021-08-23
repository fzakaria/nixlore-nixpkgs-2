From: "Sergei Trofimovich" <slyich@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.backports-entry-points-selectable: 1.0.4 -> 1.1.0
Date: Mon, 23 Aug 2021 22:29:39 +0000
Message-ID: <135478.patch.1c98266437f4@nixpkgs.nixlore.dev>
In-Reply-To: <135478@nixpkgs.nixlore.dev>
References: <135478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135478/commits/1c98266437f48a8e9848fcecbffaf79d0c2b7345
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes test failures against python3Packages.importlib-metadat-4.6.4
(failure introduced in ef870b8 "python3Packages.importlib-metadata: 4.0.1 -> 4.6.4").
---
 .../backports-entry-points-selectable/default.nix             | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
index 02117f7282e3..a8dc02c2a7d4 100644
--- a/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
+++ b/pkgs/development/python-modules/backports-entry-points-selectable/default.nix
@@ -8,13 +8,13 @@
 
 buildPythonPackage rec {
   pname = "backports.entry-points-selectable";
-  version = "1.0.4";
+  version = "1.1.0";
 
   src = fetchPypi {
     inherit version;
     # pypi project name and tarball name differ
     pname = builtins.replaceStrings [ "-" ] [ "_" ] pname;
-    sha256 = "4acda84d96855beece3bf9aad9a1030aceb5f744b8ce9af7d5ee6dd672cdd3bd";
+    sha256 = "0shz6rkpidyw3bayad03274p4m1g1qk4j4dfnvd9dhf11qk6i14q";
   };
 
   format = "pyproject";
