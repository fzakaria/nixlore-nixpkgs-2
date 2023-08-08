From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python311Packages.hahomematic: 2023.7.3 -> 2023.8.2
Date: Tue, 08 Aug 2023 07:53:17 +0000
Message-ID: <247885.patch.5fda11d324f9@nixpkgs.nixlore.dev>
In-Reply-To: <247885@nixpkgs.nixlore.dev>
References: <247885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247885/commits/5fda11d324f9db6cc6be31303c135a42b1c68b60
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/danielperna84/hahomematic/compare/refs/tags/2023.7.3...2023.8.2

Changelog: https://github.com/danielperna84/hahomematic/releases/tag/2023.8.2
---
 pkgs/development/python-modules/hahomematic/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/hahomematic/default.nix b/pkgs/development/python-modules/hahomematic/default.nix
index 60d7424a7ed4..2b50731f26af 100644
--- a/pkgs/development/python-modules/hahomematic/default.nix
+++ b/pkgs/development/python-modules/hahomematic/default.nix
@@ -16,7 +16,7 @@
 
 buildPythonPackage rec {
   pname = "hahomematic";
-  version = "2023.7.3";
+  version = "2023.8.2";
   format = "pyproject";
 
   disabled = pythonOlder "3.9";
@@ -25,7 +25,7 @@ buildPythonPackage rec {
     owner = "danielperna84";
     repo = pname;
     rev = "refs/tags/${version}";
-    hash = "sha256-kMLTiXTgd3H6/lrnv2tsSbChrt0x2+F/LbWKABMwbDI=";
+    hash = "sha256-ZKL973k79MhZa6dB8XGpj/x1/gxinDQw+s0MPAHGs0E=";
   };
 
   nativeBuildInputs = [
