From: "Theodore Ni" <3806110+tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3.pkgs.virtualenv: add pip test dependency
Date: Sat, 05 Aug 2023 09:54:58 +0000
Message-ID: <247313.patch.6214fa77178c@nixpkgs.nixlore.dev>
In-Reply-To: <247313@nixpkgs.nixlore.dev>
References: <247313@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247313/commits/6214fa77178c790232ef293e3cfbab19b91eb9d9
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/virtualenv/default.nix | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/pkgs/development/python-modules/virtualenv/default.nix b/pkgs/development/python-modules/virtualenv/default.nix
index 10602bfd4f3a..5edd6088ec25 100644
--- a/pkgs/development/python-modules/virtualenv/default.nix
+++ b/pkgs/development/python-modules/virtualenv/default.nix
@@ -11,6 +11,7 @@
 , hatch-vcs
 , hatchling
 , importlib-metadata
+, pip
 , platformdirs
 , pytest-freezegun
 , pytest-mock
@@ -47,6 +48,7 @@ buildPythonPackage rec {
   nativeCheckInputs = [
     cython
     flaky
+    pip
     pytest-freezegun
     pytest-mock
     pytest-timeout
