From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.furo: 2022.6.21 -> 2022.9.15
Date: Fri, 16 Sep 2022 04:13:19 +0000
Message-ID: <191444.patch.e3f966c2bf72@nixpkgs.nixlore.dev>
In-Reply-To: <191444@nixpkgs.nixlore.dev>
References: <191444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191444/commits/e3f966c2bf72e4544764e7c7a268940e8c5f584e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/furo/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/furo/default.nix b/pkgs/development/python-modules/furo/default.nix
index cd97c2b5697c..5378a1e9739b 100644
--- a/pkgs/development/python-modules/furo/default.nix
+++ b/pkgs/development/python-modules/furo/default.nix
@@ -9,7 +9,7 @@
 
 buildPythonPackage rec {
   pname = "furo";
-  version = "2022.6.21";
+  version = "2022.9.15";
   format = "wheel";
   disable = pythonOlder "3.6";
 
@@ -17,7 +17,7 @@ buildPythonPackage rec {
     inherit pname version format;
     dist = "py3";
     python = "py3";
-    sha256 = "sha256-Bhto4yM0Xif8ugJM8zoed/Pf2NmYdBC+gidJpwbirdY=";
+    sha256 = "sha256-kSnerR916ftPpAdhLx1aDQMgdn5hVsklqv4282L5sRo=";
   };
 
   propagatedBuildInputs = [
