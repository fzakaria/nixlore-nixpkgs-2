From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.mayavi: 4.7.4 -> 4.8.0
Date: Tue, 12 Jul 2022 18:18:29 +0000
Message-ID: <181256.patch.0c95ce31ed17@nixpkgs.nixlore.dev>
In-Reply-To: <181256@nixpkgs.nixlore.dev>
References: <181256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181256/commits/0c95ce31ed17db6e463769919ebd24f8a88415d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mayavi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mayavi/default.nix b/pkgs/development/python-modules/mayavi/default.nix
index 7ffbbf888f34..55f8fca0c35e 100644
--- a/pkgs/development/python-modules/mayavi/default.nix
+++ b/pkgs/development/python-modules/mayavi/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage rec {
   pname = "mayavi";
-  version = "4.7.4";
+  version = "4.8.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.8";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "ec50e7ec6afb0f9224ad1863d104a0d1ded6c8deb13e720652007aaca2303332";
+    sha256 = "sha256-TGBDYdn1+juBvhjVvxTzBlCw7jju1buhbMikQ5QXj2M=";
   };
 
   postPatch = ''
