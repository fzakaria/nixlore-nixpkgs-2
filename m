From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.clvm-tools-rs: 0.1.19 -> 0.1.24
Date: Thu, 03 Nov 2022 22:36:57 +0000
Message-ID: <199417.patch.e9eb56ab08cf@nixpkgs.nixlore.dev>
In-Reply-To: <199417@nixpkgs.nixlore.dev>
References: <199417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199417/commits/e9eb56ab08cf8d438dfe4bdbe713f6f57b8fbc13
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clvm-tools-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clvm-tools-rs/default.nix b/pkgs/development/python-modules/clvm-tools-rs/default.nix
index 3d88084169a1..3a024faacf8d 100644
--- a/pkgs/development/python-modules/clvm-tools-rs/default.nix
+++ b/pkgs/development/python-modules/clvm-tools-rs/default.nix
@@ -7,7 +7,7 @@
 
 buildPythonPackage rec {
   pname = "clvm-tools-rs";
-  version = "0.1.19";
+  version = "0.1.24";
   disabled = pythonOlder "3.7";
   format = "pyproject";
 
@@ -15,13 +15,13 @@ buildPythonPackage rec {
     owner = "Chia-Network";
     repo = "clvm_tools_rs";
     rev = version;
-    sha256 = "sha256-LQbFBZBLUAjyqIAWIn+N8tUrBMskRoKvMMg5gfTyVU8=";
+    sha256 = "sha256-1pXbmurR94JUPEUMCw0oFc4D8zL+TMbDLilbHEVqpzU=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    sha256 = "sha256-LcDWpMM+PUElsXO82H6QVOp338+NduC/j3pXQKSni3I=";
+    sha256 = "sha256-q7v4NY4EcKJ/LHoKM9BsitLnTfBpGc5p53FQ3CCL8Ls=";
   };
 
   nativeBuildInputs = with rustPlatform; [
