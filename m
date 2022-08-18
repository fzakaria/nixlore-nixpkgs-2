From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python310Packages.cryptography: remove empty dev output
Date: Thu, 18 Aug 2022 19:26:49 +0000
Message-ID: <187333.patch.dc3e75802bf3@nixpkgs.nixlore.dev>
In-Reply-To: <187333@nixpkgs.nixlore.dev>
References: <187333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/187333/commits/dc3e75802bf3ca99dffb64a0578d3403d8e27ecd
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/cryptography/default.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/development/python-modules/cryptography/default.nix b/pkgs/development/python-modules/cryptography/default.nix
index 1442b784cb37..873d1b99356a 100644
--- a/pkgs/development/python-modules/cryptography/default.nix
+++ b/pkgs/development/python-modules/cryptography/default.nix
@@ -44,8 +44,6 @@ buildPythonPackage rec {
 
   cargoRoot = "src/rust";
 
-  outputs = [ "out" "dev" ];
-
   nativeBuildInputs = lib.optionals (!isPyPy) [
     cffi
   ] ++ [
