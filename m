From: "Antoine Eiche" <lewo@abesis.fr>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] pythonPackages.boto3: 1.13.23 -> 1.14.5
Date: Thu, 18 Jun 2020 16:31:34 +0000
Message-ID: <91047.patch.02a69d2e329d@nixpkgs.nixlore.dev>
In-Reply-To: <91047@nixpkgs.nixlore.dev>
References: <91047@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91047/commits/02a69d2e329d9fd65cda5acb9ba8468f65b5884a
X-GitHub-Login: nlewo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/boto3/default.nix b/pkgs/development/python-modules/boto3/default.nix
index 1baa668d3c89..2ee48bbede55 100644
--- a/pkgs/development/python-modules/boto3/default.nix
+++ b/pkgs/development/python-modules/boto3/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage rec {
   pname =  "boto3";
-  version = "1.13.23"; # N.B: if you change this, change botocore too
+  version = "1.14.5"; # N.B: if you change this, change botocore too
 
   src = fetchPypi {
     inherit pname version;
-    sha256 = "bcaa88b2f81b88741c47da52f3414c876236700441df87b6198f860e6a200d6f";
+    sha256 = "1f0snhmzpxk6q66gpvrnyxfpq4863db3zfg9bx7axqrjcizr763h";
   };
 
   propagatedBuildInputs = [ botocore jmespath s3transfer ] ++ lib.optionals (!isPy3k) [ futures ];
