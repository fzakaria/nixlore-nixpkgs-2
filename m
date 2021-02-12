From: "Andrea Bedini" <andrea@andreabedini.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] aws-sam-translator: remove andreabedini from maintainers
Date: Fri, 12 Feb 2021 06:40:40 +0000
Message-ID: <112863.patch.91c180188fd7@nixpkgs.nixlore.dev>
In-Reply-To: <112863@nixpkgs.nixlore.dev>
References: <112863@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112863/commits/91c180188fd7d1bc379eabdb64bdb67f3a428ed1
X-GitHub-Login: andreabedini
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aws-sam-translator/default.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/development/python-modules/aws-sam-translator/default.nix b/pkgs/development/python-modules/aws-sam-translator/default.nix
index 52298faa0cc8..07f250ea8675 100644
--- a/pkgs/development/python-modules/aws-sam-translator/default.nix
+++ b/pkgs/development/python-modules/aws-sam-translator/default.nix
@@ -30,6 +30,5 @@ buildPythonPackage rec {
     homepage = "https://github.com/awslabs/serverless-application-model";
     description = "Python library to transform SAM templates into AWS CloudFormation templates";
     license = lib.licenses.asl20;
-    maintainers = [ lib.maintainers.andreabedini ];
   };
 }
