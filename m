From: "Sandro" <sandro.jaeckel@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] coreboot-toolchain: minor cleanup
Date: Mon, 11 Oct 2021 13:20:16 +0000
Message-ID: <141257.patch.3ae4c035be8d@nixpkgs.nixlore.dev>
In-Reply-To: <141257@nixpkgs.nixlore.dev>
References: <141257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141257/commits/3ae4c035be8d509d3264d5940754013064abb9e5
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/misc/coreboot-toolchain/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/misc/coreboot-toolchain/default.nix b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
index bd5a6d778126..fc8277625a9d 100644
--- a/pkgs/development/tools/misc/coreboot-toolchain/default.nix
+++ b/pkgs/development/tools/misc/coreboot-toolchain/default.nix
@@ -9,7 +9,7 @@ stdenvNoCC.mkDerivation rec {
 
   src = fetchgit {
     url = "https://review.coreboot.org/coreboot";
-    rev = "${version}";
+    rev = version;
     sha256 = "00xr74yc0kj9rrqa1a8b7bih865qlp9i4zs67ysavkfrjrwwssxm";
   };
 
