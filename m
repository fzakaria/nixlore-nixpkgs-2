From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/8] python3Packages.requests: 2.27.0 -> 2.27.1
Date: Mon, 03 Jan 2022 21:46:32 +0000
Message-ID: <153402.patch.791721a64011@nixpkgs.nixlore.dev>
In-Reply-To: <153402@nixpkgs.nixlore.dev>
References: <153402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/153402/commits/791721a640117ab3dc2d5462ff4df606772a7ec2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/requests/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/requests/default.nix b/pkgs/development/python-modules/requests/default.nix
index bcd47e16ed6f..f5b021801f41 100644
--- a/pkgs/development/python-modules/requests/default.nix
+++ b/pkgs/development/python-modules/requests/default.nix
@@ -19,11 +19,11 @@
 
 buildPythonPackage rec {
   pname = "requests";
-  version = "2.27.0";
+  version = "2.27.1";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-jlZDkFvyCjCOJeTB3TeRF8CQAL+KguvMxGLPsbNKFrU=";
+    hash = "sha256-aNfFb9WomZiHco7zBKbRLtx7508c+kdxT8i0FFJcmmE=";
   };
 
   patches = [
