From: "Yi Xu" <yi.xu@keeptruckin.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] Use 1.0.0 for kfp and kfp-server-api instead
Date: Thu, 16 Jul 2020 23:22:53 +0000
Message-ID: <93310.patch.71f0b05616e3@nixpkgs.nixlore.dev>
In-Reply-To: <93310@nixpkgs.nixlore.dev>
References: <93310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93310/commits/71f0b05616e32ac86567d8643ee437c8fd98d7da
X-GitHub-Login: yixu34
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/kfp-server-api/default.nix | 4 ++--
 pkgs/development/python-modules/kfp/default.nix            | 4 ++--
 2 files changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/kfp-server-api/default.nix b/pkgs/development/python-modules/kfp-server-api/default.nix
index 7fed9bfe91bf..968bd347bbb0 100644
--- a/pkgs/development/python-modules/kfp-server-api/default.nix
+++ b/pkgs/development/python-modules/kfp-server-api/default.nix
@@ -2,11 +2,11 @@
 
 buildPythonPackage rec {
   pname = "kfp-server-api";
-  version = "0.5.0";
+  version = "1.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0d1rm3azjhksh21ilifndlbkli4255w7flykyrsw317yswdg2cmn";
+    sha256 = "14h3na1a8ansdlf1gjhbhabh58y14vfpqn60cjr3744rbk7z6kg7";
   };
 
   propagatedBuildInputs = [ six urllib3 python-dateutil ];
diff --git a/pkgs/development/python-modules/kfp/default.nix b/pkgs/development/python-modules/kfp/default.nix
index 4776aa91d65b..c4c8b8fc5cd4 100644
--- a/pkgs/development/python-modules/kfp/default.nix
+++ b/pkgs/development/python-modules/kfp/default.nix
@@ -3,11 +3,11 @@
 
 buildPythonPackage rec {
   pname = "kfp";
-  version = "0.5.1";
+  version = "1.0.0";
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "0dnlh156gcwai2q9vfda91dpcn07d6lwmayal8xvpnm4j4hdr1gy";
+    sha256 = "184f90gajkljfw8i5f6spmz7ifzrb40z2dkgmwk0s3cij1bza9r9";
   };
 
   propagatedBuildInputs = [
