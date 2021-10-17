From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/20] python3Packages.httpx-socks: 0.5.1 -> 0.6.0
Date: Sun, 17 Oct 2021 11:01:15 +0000
Message-ID: <141974.patch.b1bd79c278ec@nixpkgs.nixlore.dev>
In-Reply-To: <141974@nixpkgs.nixlore.dev>
References: <141974@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141974/commits/b1bd79c278ec8a7e2db04b50a9ad131da928cc80
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/httpx-socks/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx-socks/default.nix b/pkgs/development/python-modules/httpx-socks/default.nix
index 886e41febce2..737bff65df55 100644
--- a/pkgs/development/python-modules/httpx-socks/default.nix
+++ b/pkgs/development/python-modules/httpx-socks/default.nix
@@ -19,7 +19,7 @@
 
 buildPythonPackage rec {
   pname = "httpx-socks";
-  version = "0.5.1";
+  version = "0.6.0";
   format = "setuptools";
 
   disabled = pythonOlder "3.6";
@@ -28,7 +28,7 @@ buildPythonPackage rec {
     owner = "romis2012";
     repo = pname;
     rev = "v${version}";
-    sha256 = "sha256-Cwazage26FkFOf0NObwhdfb35scT3SaX3UJFaoH733g=";
+    sha256 = "sha256-rzegOwOKFSj5FOfaGnOZVsDf/Q8iq4v+wOaASGR9DyI=";
   };
 
   propagatedBuildInputs = [
