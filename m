From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.tidalapi: 0.7.0 -> 0.7.1
Date: Tue, 18 Jul 2023 01:32:48 +0000
Message-ID: <244084.patch.7128c51d6e5f@nixpkgs.nixlore.dev>
In-Reply-To: <244084@nixpkgs.nixlore.dev>
References: <244084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244084/commits/7128c51d6e5f9d238bee7169143c5d7cfc06a188
X-GitHub-Login: github-actions
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 634fa7716ba4c67b02270b56a8438e400c5bfe38)
---
 pkgs/development/python-modules/tidalapi/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tidalapi/default.nix b/pkgs/development/python-modules/tidalapi/default.nix
index 405b7cea1198..7d9ac9a6044a 100644
--- a/pkgs/development/python-modules/tidalapi/default.nix
+++ b/pkgs/development/python-modules/tidalapi/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "tidalapi";
-  version = "0.7.0";
+  version = "0.7.1";
   format = "setuptools";
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-LdlTBkCOb7tXiupsNJ5lbk38syKXeADvi2IdGpW/dk8=";
+    hash = "sha256-ttOjw6VXR36QL/GUQXjpPWrE617Bmdt0piUsA4O5W/g=";
   };
 
   propagatedBuildInputs = [
