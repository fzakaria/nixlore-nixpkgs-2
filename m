From: "Andrea Scarpino" <andrea@scarpino.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/11] Update pkgs/development/python-modules/ansible-compat/default.nix
Date: Tue, 21 Sep 2021 22:41:41 +0000
Message-ID: <138849.patch.30f3bbceee44@nixpkgs.nixlore.dev>
In-Reply-To: <138849@nixpkgs.nixlore.dev>
References: <138849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138849/commits/30f3bbceee44d1f1b75c2633b750f4549b5f4426
X-GitHub-Login: ilpianista
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-authored-by: Sandro <sandro.jaeckel@gmail.com>
---
 pkgs/development/python-modules/ansible-compat/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/ansible-compat/default.nix b/pkgs/development/python-modules/ansible-compat/default.nix
index fed15c522d47..61ae4fc343d7 100644
--- a/pkgs/development/python-modules/ansible-compat/default.nix
+++ b/pkgs/development/python-modules/ansible-compat/default.nix
@@ -27,7 +27,7 @@ buildPythonPackage rec {
   ];
 
   checkInputs = [
-    pytest
+    pytestCheckHook
     pytest-mock
     flaky
     packaging
