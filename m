From: "Aaron Janse" <aaron@ajanse.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 03/22] fix some whitespace
Date: Sat, 15 Aug 2020 23:27:51 +0000
Message-ID: <95542.patch.3f3491d64d24@nixpkgs.nixlore.dev>
In-Reply-To: <95542@nixpkgs.nixlore.dev>
References: <95542@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95542/commits/3f3491d64d24e87534a11d0f78e2ffea13150749
X-GitHub-Login: aaronjanse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/build-support/rust/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/build-support/rust/default.nix b/pkgs/build-support/rust/default.nix
index 10488f4d3726..0f3ff2b70e69 100644
--- a/pkgs/build-support/rust/default.nix
+++ b/pkgs/build-support/rust/default.nix
@@ -75,7 +75,7 @@ let
     else ''
       cargoDepsCopy="$sourceRoot/${cargoVendorDir}"
     '';
-  
+
   targetIsJSON = stdenv.lib.hasSuffix ".json" target;
 
   # see https://github.com/rust-lang/cargo/blob/964a16a28e234a3d397b2a7031d4ab4a428b1391/src/cargo/core/compiler/compile_kind.rs#L151-L168
