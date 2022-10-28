From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python310Packages.pynamodb: 5.2.1 -> 5.2.3
Date: Fri, 28 Oct 2022 01:01:17 +0000
Message-ID: <198182.patch.99b1fb1c1f87@nixpkgs.nixlore.dev>
In-Reply-To: <198182@nixpkgs.nixlore.dev>
References: <198182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198182/commits/99b1fb1c1f8791d3c98368e22cfe39fcb6b52e47
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pynamodb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pynamodb/default.nix b/pkgs/development/python-modules/pynamodb/default.nix
index d3b39457438c..b0a83e293e52 100644
--- a/pkgs/development/python-modules/pynamodb/default.nix
+++ b/pkgs/development/python-modules/pynamodb/default.nix
@@ -11,11 +11,11 @@
 
 buildPythonPackage rec {
   pname = "pynamodb";
-  version = "5.2.1";
+  version = "5.2.3";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-x6nFV7UjZLwJJX7dADeO68dSWLvaoP4FD8ziNWFJ+Qo=";
+    sha256 = "sha256-lgGlHllIiwUy5RN9HJcMJT4XVKu6DihSQi6Usbfpp10=";
   };
 
   propagatedBuildInputs = [ python-dateutil botocore ];
