From: =?utf-8?q?Sandro_J=C3=A4ckel?= <sandro.jaeckel@sap.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python310Packages.bcrypt: cleanup
Date: Tue, 20 Sep 2022 14:38:22 +0000
Message-ID: <192087.patch.889ee4dc5b88@nixpkgs.nixlore.dev>
In-Reply-To: <192087@nixpkgs.nixlore.dev>
References: <192087@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192087/commits/889ee4dc5b88c5b6f341f36a0e417f19b24ceef7
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/bcrypt/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/bcrypt/default.nix b/pkgs/development/python-modules/bcrypt/default.nix
index 46569d5dedf5..051879c2ac1f 100644
--- a/pkgs/development/python-modules/bcrypt/default.nix
+++ b/pkgs/development/python-modules/bcrypt/default.nix
@@ -39,8 +39,8 @@ buildPythonPackage rec {
   nativeBuildInputs = [
     setuptools
     setuptools-rust
-    rustPlatform.cargoSetupHook
   ] ++ (with rustPlatform; [
+    cargoSetupHook
     rust.cargo
     rust.rustc
   ]);
