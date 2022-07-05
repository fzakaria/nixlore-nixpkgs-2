From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] Update pkgs/development/python-modules/torpy/default.nix
Date: Tue, 05 Jul 2022 12:51:42 +0000
Message-ID: <180229.patch.d8c1d56cd474@nixpkgs.nixlore.dev>
In-Reply-To: <180229@nixpkgs.nixlore.dev>
References: <180229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180229/commits/d8c1d56cd474d7af07b2482fefda6e15d4f61abc
X-GitHub-Login: larsr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/torpy/default.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/torpy/default.nix b/pkgs/development/python-modules/torpy/default.nix
index 5ac34bc03a00..7602e6680841 100644
--- a/pkgs/development/python-modules/torpy/default.nix
+++ b/pkgs/development/python-modules/torpy/default.nix
@@ -29,8 +29,7 @@ buildPythonPackage rec {
     pytestCheckHook
   ];
 
-
-  disabledTestPaths =[
+  disabledTestPaths = [
     # requires network
     "tests/integration"
   ];
