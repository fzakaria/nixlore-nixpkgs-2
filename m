From: "R. RyanTM" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python38Packages.pyodbc: 4.0.31 -> 4.0.32
Date: Sun, 22 Aug 2021 03:48:11 +0000
Message-ID: <135174.patch.763f92278b75@nixpkgs.nixlore.dev>
In-Reply-To: <135174@nixpkgs.nixlore.dev>
References: <135174@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135174/commits/763f92278b75bec84f7374db0ed2b1c95da838bc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyodbc/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyodbc/default.nix b/pkgs/development/python-modules/pyodbc/default.nix
index 08ee6db35ec7..37e7137d3b8f 100644
--- a/pkgs/development/python-modules/pyodbc/default.nix
+++ b/pkgs/development/python-modules/pyodbc/default.nix
@@ -2,12 +2,12 @@
 
 buildPythonPackage rec {
   pname = "pyodbc";
-  version = "4.0.31";
+  version = "4.0.32";
   disabled = isPyPy;  # use pypypdbc instead
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "89256e79d23415887cacf0a821f9f94baa5d833080521d456687d5e88c40c226";
+    sha256 = "9be5f0c3590655e1968488410fe3528bb8023d527e7ccec1f663d64245071a6b";
   };
 
   buildInputs = [ unixODBC ];
