From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python310Packages.pybigwWig: normalize pname
Date: Fri, 03 Mar 2023 15:52:18 +0000
Message-ID: <219377.patch.151ff48bb4bf@nixpkgs.nixlore.dev>
In-Reply-To: <219377@nixpkgs.nixlore.dev>
References: <219377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219377/commits/151ff48bb4bf977311746c9a4e5f21b836c6e413
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pybigwig/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pybigwig/default.nix b/pkgs/development/python-modules/pybigwig/default.nix
index 1a7a63ee5f48..4e3f0d5af719 100644
--- a/pkgs/development/python-modules/pybigwig/default.nix
+++ b/pkgs/development/python-modules/pybigwig/default.nix
@@ -7,11 +7,12 @@
 }:
 
 buildPythonPackage rec {
-  pname = "pyBigWig";
+  pname = "pybigwig";
   version = "0.3.18";
 
   src = fetchPypi {
-    inherit pname version;
+    pname = "pyBigWig";
+    inherit version;
     sha256 = "4c2a8c571b4100ad7c4c318c142eb48558646be52aaab28215a70426f5be31bc";
   };
 
