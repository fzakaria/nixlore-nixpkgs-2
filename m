From: "Stig Palmquist" <git@stig.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pythonPackages.tpm2-pytss: propagate setuptools-scm
Date: Fri, 29 Jul 2022 20:40:45 +0000
Message-ID: <183798.patch.a5405a800788@nixpkgs.nixlore.dev>
In-Reply-To: <183798@nixpkgs.nixlore.dev>
References: <183798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183798/commits/a5405a800788eeaa98be1aca4850453f9fa3b461
X-GitHub-Login: stigtsp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As this fixes build of tpm2-pkcs11
---
 pkgs/development/python-modules/tpm2-pytss/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/tpm2-pytss/default.nix b/pkgs/development/python-modules/tpm2-pytss/default.nix
index 8f8d49d34f1a..89720eba5448 100644
--- a/pkgs/development/python-modules/tpm2-pytss/default.nix
+++ b/pkgs/development/python-modules/tpm2-pytss/default.nix
@@ -30,7 +30,6 @@ buildPythonPackage rec {
     cffi
     pkgconfig # this is the python module
     pkg-config # this is the actual pkg-config tool
-    setuptools-scm
   ];
 
   buildInputs = [
@@ -42,6 +41,7 @@ buildPythonPackage rec {
     asn1crypto
     cryptography
     pyyaml
+    setuptools-scm
   ];
 
   # https://github.com/tpm2-software/tpm2-pytss/issues/341
