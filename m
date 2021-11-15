From: "Vincent Haupert" <mail@vincent-haupert.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 21/23] sgx-sdk: fix typo
Date: Mon, 15 Nov 2021 01:21:33 +0000
Message-ID: <146058.patch.68201583056b@nixpkgs.nixlore.dev>
In-Reply-To: <146058@nixpkgs.nixlore.dev>
References: <146058@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146058/commits/68201583056b6183d284754d0315be97e4c25b50
X-GitHub-Login: veehaitch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/os-specific/linux/sgx-sdk/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/os-specific/linux/sgx-sdk/default.nix b/pkgs/os-specific/linux/sgx-sdk/default.nix
index 1c523b48ba23..611a402e66f9 100644
--- a/pkgs/os-specific/linux/sgx-sdk/default.nix
+++ b/pkgs/os-specific/linux/sgx-sdk/default.nix
@@ -55,7 +55,7 @@ stdenv.mkDerivation rec {
 
       # Make sure we use the correct version to build IPP Crypto
       grep -q 'optlib_name=${optlibName}' "$src/download_prebuilt.sh" \
-        || (echo "Could not find expected optimized libs ${optlibName} in in linux-sgx source" >&2 && exit 1)
+        || (echo "Could not find expected optimized libs ${optlibName} in linux-sgx source" >&2 && exit 1)
 
       # Add missing sgx_ippcp.h: https://github.com/intel/linux-sgx/pull/752
       ln -s ${sgxIPPCryptoHeader} "$sourceRoot/external/ippcp_internal/inc/sgx_ippcp.h"
