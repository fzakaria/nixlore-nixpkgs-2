From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Apply suggestions from code review
Date: Fri, 15 Jul 2022 08:45:52 +0000
Message-ID: <181584.patch.4f3f9c5b02df@nixpkgs.nixlore.dev>
In-Reply-To: <181584@nixpkgs.nixlore.dev>
References: <181584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181584/commits/4f3f9c5b02df60c894c6b7ad20edde1c933a1c97
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/testcontainers/default.nix | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/testcontainers/default.nix b/pkgs/development/python-modules/testcontainers/default.nix
index 65c8ed8bf460..a690be883340 100644
--- a/pkgs/development/python-modules/testcontainers/default.nix
+++ b/pkgs/development/python-modules/testcontainers/default.nix
@@ -3,7 +3,8 @@
 , buildPythonPackage
 , deprecation
 , docker
-, wrapt }:
+, wrapt
+}:
 
 buildPythonPackage rec {
   pname = "testcontainers";
@@ -30,9 +31,7 @@ buildPythonPackage rec {
   ];
 
   meta = with lib; {
-    description = ''
-      Allows using docker containers for functional and integration testing
-    '';
+    description = "Allows using docker containers for functional and integration testing";
     homepage = "https://github.com/testcontainers/testcontainers-python";
     license = licenses.asl20;
     maintainers = with maintainers; [ onny ];
