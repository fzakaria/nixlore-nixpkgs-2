From: =?utf-8?q?Zolt=C3=A1n_Reegn?= <zoltan.reegn@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.botocore: 1.27.42 -> 1.27.80
Date: Sun, 25 Sep 2022 21:19:31 +0000
Message-ID: <192949.patch.54ecc4630dba@nixpkgs.nixlore.dev>
In-Reply-To: <192949@nixpkgs.nixlore.dev>
References: <192949@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192949/commits/54ecc4630dbaa66687d4d8aca3419f13193e8ff2
X-GitHub-Login: reegnz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index d7e525897604..88bf3d6d0cf5 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.27.42"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.27.80"; # N.B: if you change this, change boto3 and awscli to a matching version
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "sha256-OKGApmZsWpsGmnXsPPN0/ypkw+kMnySpFoWLzesERW0=";
+    sha256 = "sha256-D4uTfEHn6pLFN06D1UwAbZnZ+fogMXX7+x3tdMKOl1k=";
   };
 
   propagatedBuildInputs = [
