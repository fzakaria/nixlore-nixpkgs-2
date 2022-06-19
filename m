From: "Echo Nolan" <echo@echonolan.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] psutil: 5.9.0 -> 5.9.1
Date: Sun, 19 Jun 2022 18:27:16 +0000
Message-ID: <178265.patch.e2448ae84e4f@nixpkgs.nixlore.dev>
In-Reply-To: <178265@nixpkgs.nixlore.dev>
References: <178265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178265/commits/e2448ae84e4fde84a3be586640609c1ab5e9e9e4
X-GitHub-Login: enolan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/psutil/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/psutil/default.nix b/pkgs/development/python-modules/psutil/default.nix
index 581e83ddf1a2..67a1b18b0a41 100644
--- a/pkgs/development/python-modules/psutil/default.nix
+++ b/pkgs/development/python-modules/psutil/default.nix
@@ -8,11 +8,11 @@
 
 buildPythonPackage rec {
   pname = "psutil";
-  version = "5.9.0";
+  version = "5.9.1";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "869842dbd66bb80c3217158e629d6fceaecc3a3166d3d1faee515b05dd26ca25";
+    sha256 = "sha256-V/GBm12elc37DIgailt9VC7Qt8Ui1XVwaoC+3ISMiVQ=";
   };
 
   # We have many test failures on various parts of the package:
