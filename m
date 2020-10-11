From: "OPNA2608" <christoph.neidahl@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] halide: enable on aarch64-linux
Date: Sun, 11 Oct 2020 03:28:33 +0000
Message-ID: <100202.patch.0a24ff069e4b@nixpkgs.nixlore.dev>
In-Reply-To: <100202@nixpkgs.nixlore.dev>
References: <100202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100202/commits/0a24ff069e4bbfbca84e03a23ae998660cdf251f
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/halide/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/halide/default.nix b/pkgs/development/compilers/halide/default.nix
index c3e1c2af1d4f..1ff821edf800 100644
--- a/pkgs/development/compilers/halide/default.nix
+++ b/pkgs/development/compilers/halide/default.nix
@@ -49,7 +49,7 @@ llvmPackages.stdenv.mkDerivation rec {
     description = "C++ based language for image processing and computational photography";
     homepage = "https://halide-lang.org";
     license = licenses.mit;
-    platforms = [ "i686-linux" "x86_64-linux" ];
+    platforms = [ "i686-linux" "x86_64-linux" "aarch64-linux" ];
     maintainers = [ maintainers.ck3d ];
   };
 }
