From: "Yt" <happysalada@tuta.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/13] Update pkgs/development/python-modules/paddlepaddle/default.nix
Date: Sat, 19 Aug 2023 06:13:36 +0000
Message-ID: <250115.patch.e89a09ae0d5b@nixpkgs.nixlore.dev>
In-Reply-To: <250115@nixpkgs.nixlore.dev>
References: <250115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250115/commits/e89a09ae0d5b11f320832e0a11785b821c3cc3e5
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: OTABI Tomoya <tomoya.otabi@gmail.com>
---
 pkgs/development/python-modules/paddlepaddle/default.nix | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/paddlepaddle/default.nix b/pkgs/development/python-modules/paddlepaddle/default.nix
index b985be3f7314..ef8cbdf0c794 100644
--- a/pkgs/development/python-modules/paddlepaddle/default.nix
+++ b/pkgs/development/python-modules/paddlepaddle/default.nix
@@ -62,11 +62,8 @@ buildPythonPackage {
     fixRunPath $out/${python.sitePackages}/paddle/fluid/libpaddle.so
   '';
 
-  nativeBuildInputs = [
-    setuptools
-  ];
-
   propagatedBuildInputs = [
+    setuptools
     httpx
     numpy
     protobuf
