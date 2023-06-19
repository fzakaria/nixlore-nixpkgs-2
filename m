From: "nviets" <nathan.viets@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] Removed reference to gcc11Stdenv in cuda-samples
Date: Mon, 19 Jun 2023 16:47:51 +0000
Message-ID: <238622.patch.8df25c97dd22@nixpkgs.nixlore.dev>
In-Reply-To: <238622@nixpkgs.nixlore.dev>
References: <238622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/238622/commits/8df25c97dd22d5c0bfe031be5b078a3e6fece0a8
X-GitHub-Login: nviets
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/test/cuda/cuda-samples/generic.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/test/cuda/cuda-samples/generic.nix b/pkgs/test/cuda/cuda-samples/generic.nix
index 02035f4b3721..6015c07912eb 100644
--- a/pkgs/test/cuda/cuda-samples/generic.nix
+++ b/pkgs/test/cuda/cuda-samples/generic.nix
@@ -1,6 +1,5 @@
 { lib
 , cudaPackages
-, gcc11Stdenv
 , fetchFromGitHub
 , fetchpatch
 , addOpenGLRunpath
