From: "Samuel Ainsworth" <skainsworth@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/20] python3Packages.tensorflow-estimator: 2.4.0 -> 2.6.0
Date: Wed, 08 Sep 2021 05:35:11 +0000
Message-ID: <137069.patch.d573a5a99e01@nixpkgs.nixlore.dev>
In-Reply-To: <137069@nixpkgs.nixlore.dev>
References: <137069@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137069/commits/d573a5a99e01aef57b1938effb0cc9d08e289910
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/tensorflow-estimator/default.nix          | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/tensorflow-estimator/default.nix b/pkgs/development/python-modules/tensorflow-estimator/default.nix
index dd3b4641beaf..dea310cca38e 100644
--- a/pkgs/development/python-modules/tensorflow-estimator/default.nix
+++ b/pkgs/development/python-modules/tensorflow-estimator/default.nix
@@ -6,13 +6,13 @@
 
 buildPythonPackage rec {
   pname = "tensorflow-estimator";
-  version = "2.4.0";
+  version = "2.6.0";
   format = "wheel";
 
   src = fetchPypi {
     pname = "tensorflow_estimator";
     inherit version format;
-    sha256 = "1w0pkcslm6934qqd6m5gxyjdlnb4pbl47k6s99wsh6dyvvr7nysv";
+    sha256 = "sha256:1zasrzznw9nr42p29ss4fmv95wcvj9f55bxbq1x67nzgk24m4y6g";
   };
 
   propagatedBuildInputs = [ mock numpy absl-py ];
@@ -24,4 +24,3 @@ buildPythonPackage rec {
     maintainers = with maintainers; [ jyp ];
   };
 }
-
