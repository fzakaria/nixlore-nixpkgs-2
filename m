From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/awslambdaric/default.nix
Date: Thu, 08 Apr 2021 00:55:59 +0000
Message-ID: <118771.patch.2f9af402ffb1@nixpkgs.nixlore.dev>
In-Reply-To: <118771@nixpkgs.nixlore.dev>
References: <118771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118771/commits/2f9af402ffb19bcf7e4603065484d50a2f3f8fd7
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/awslambdaric/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/awslambdaric/default.nix b/pkgs/development/python-modules/awslambdaric/default.nix
index 3f5603a1cb0a..ff26bb6245d5 100644
--- a/pkgs/development/python-modules/awslambdaric/default.nix
+++ b/pkgs/development/python-modules/awslambdaric/default.nix
@@ -27,8 +27,7 @@ buildPythonPackage rec {
 
   meta = with lib; {
     description = "AWS Lambda Runtime Interface Client for Python";
-    homepage =
-      "https://github.com/aws/aws-lambda-python-runtime-interface-client";
+    homepage = "https://github.com/aws/aws-lambda-python-runtime-interface-client";
     license = licenses.asl20;
     maintainers = with maintainers; [ austinbutler ];
     platforms = platforms.linux;
