From: "Nathan Ringo" <nathan@remexre.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.multimethod: typo fix
Date: Wed, 11 Aug 2021 23:16:28 +0000
Message-ID: <133558.patch.191a07869aba@nixpkgs.nixlore.dev>
In-Reply-To: <133558@nixpkgs.nixlore.dev>
References: <133558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133558/commits/191a07869aba9c3d8c0d36d38e0dff3e00baefba
X-GitHub-Login: remexre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/multimethod/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/multimethod/default.nix b/pkgs/development/python-modules/multimethod/default.nix
index ded279cd8606..af2e5950dc2d 100644
--- a/pkgs/development/python-modules/multimethod/default.nix
+++ b/pkgs/development/python-modules/multimethod/default.nix
@@ -18,7 +18,7 @@ buildPythonPackage rec {
     pytest-cov
   ];
 
-  pythomImportsCheck = [
+  pythonImportsCheck = [
     "multimethod"
   ];
 
