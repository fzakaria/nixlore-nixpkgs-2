From: "ajs124" <git@ajs124.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] sgx/sdk/ipp-crypto: pin to openssl_1_1
Date: Sat, 03 Sep 2022 12:16:50 +0000
Message-ID: <189590.patch.d761390cd04a@nixpkgs.nixlore.dev>
In-Reply-To: <189590@nixpkgs.nixlore.dev>
References: <189590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189590/commits/d761390cd04a1a9510b9a4f42803878e0ca268ba
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
index 85fcfc9c554d..16f3d836833d 100644
--- a/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
+++ b/pkgs/os-specific/linux/sgx/sdk/ipp-crypto.nix
@@ -3,7 +3,7 @@
 , fetchFromGitHub
 , cmake
 , nasm
-, openssl
+, openssl_1_1
 , python3
 , extraCmakeFlags ? [ ]
 }:
@@ -30,7 +30,7 @@ stdenv.mkDerivation rec {
   nativeBuildInputs = [
     cmake
     nasm
-    openssl
+    openssl_1_1
     python3
   ];
 }
