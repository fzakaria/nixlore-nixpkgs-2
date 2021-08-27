From: "Louis Bettens" <louis@bettens.info>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] pythonPackages.clvm-rs: 0.1.10 -> 0.1.11
Date: Fri, 27 Aug 2021 09:49:00 +0000
Message-ID: <135892.patch.e884717edb91@nixpkgs.nixlore.dev>
In-Reply-To: <135892@nixpkgs.nixlore.dev>
References: <135892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135892/commits/e884717edb912ca73f4a66eb1013d7e416bd3cbb
X-GitHub-Login: bbjubjub2494
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/clvm-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/clvm-rs/default.nix b/pkgs/development/python-modules/clvm-rs/default.nix
index d1e103361423..a4dcf314fdbb 100644
--- a/pkgs/development/python-modules/clvm-rs/default.nix
+++ b/pkgs/development/python-modules/clvm-rs/default.nix
@@ -9,20 +9,20 @@
 
 buildPythonPackage rec {
   pname = "clvm_rs";
-  version = "0.1.10";
+  version = "0.1.11";
   disabled = pythonOlder "3.7";
 
   src = fetchFromGitHub {
     owner = "Chia-Network";
     repo = "clvm_rs";
     rev = version;
-    sha256 = "sha256-ersQ5jz2dW9paWFqgkwmwLZkkqKxhT0lTRt78cRRoSc=";
+    sha256 = "sha256-PXx7PKkqTb5slP8Z3z6yuWYrSEJSeGe75LmEvTFLKbQ=";
   };
 
   cargoDeps = rustPlatform.fetchCargoTarball {
     inherit src;
     name = "${pname}-${version}";
-    sha256 = "sha256-tJWTHTSg9HLd/7m7P3ZJw+QRgkIvt/SvtjFI0oKctxU=";
+    sha256 = "sha256-sztmQeNECR8KSWd+CwkWOip7DAr/pnacjaIvuakymcs=";
   };
 
   format = "pyproject";
