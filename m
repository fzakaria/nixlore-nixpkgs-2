From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cupy: 10.2.0 -> 10.3.0
Date: Fri, 01 Apr 2022 02:25:05 +0000
Message-ID: <166745.patch.1954555b2e2c@nixpkgs.nixlore.dev>
In-Reply-To: <166745@nixpkgs.nixlore.dev>
References: <166745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166745/commits/1954555b2e2cc53694530ea3d70bb3557378e81e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cupy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/cupy/default.nix b/pkgs/development/python-modules/cupy/default.nix
index 2ae38e50513a..c703f53f1cca 100644
--- a/pkgs/development/python-modules/cupy/default.nix
+++ b/pkgs/development/python-modules/cupy/default.nix
@@ -7,12 +7,12 @@
 
 buildPythonPackage rec {
   pname = "cupy";
-  version = "10.2.0";
+  version = "10.3.0";
   disabled = !isPy3k;
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-5ovvA76QGOsOnVztMfDgLerks5nJrKR08rLc+ArmWA8=";
+    sha256 = "sha256-wdWcfGqdJDvvlB+Q/tSTYp7PglopPfX/UAxxVGsDefc=";
   };
 
   preConfigure = ''
