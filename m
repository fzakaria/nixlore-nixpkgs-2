From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3.pkgs.botocore: 1.16.6 -> 1.16.26
Date: Thu, 18 Jun 2020 09:43:49 +0000
Message-ID: <90721.patch.1d830718c2af@nixpkgs.nixlore.dev>
In-Reply-To: <90721@nixpkgs.nixlore.dev>
References: <90721@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90721/commits/1d830718c2afc58c86c49dd8a8159b32a51a4d41
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a newer version in staging next. However this would also need
require to upgrade boto3. Since boto3 is broken atm, we just do a minor bump here.
---
 pkgs/development/python-modules/botocore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/botocore/default.nix b/pkgs/development/python-modules/botocore/default.nix
index 9bf977f831dd..e6a489e7f2ae 100644
--- a/pkgs/development/python-modules/botocore/default.nix
+++ b/pkgs/development/python-modules/botocore/default.nix
@@ -12,11 +12,11 @@
 
 buildPythonPackage rec {
   pname = "botocore";
-  version = "1.16.6"; # N.B: if you change this, change boto3 and awscli to a matching version
+  version = "1.16.26"; # N.B: if you change this, change boto3 and awscli to a matching version
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "b9c8e0aa07770b7b371d586db41eef46e70bfc4ab47f7a1ee1acd4e9c811c6c9";
+    sha256 = "0g1drxi4lk74w1q9w35vd2ln9n0wgc9wxsgwhcl1dgwnjixli2ri";
   };
 
   propagatedBuildInputs = [
