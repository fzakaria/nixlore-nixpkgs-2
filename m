From: =?utf-8?q?Fabi=C3=A1n_Heredia_Montiel?= <fabianhjr@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?[PATCH_1/1]_cudatoolkit=5F11:_cudatoolkit=5F11=5F4_=E2=86=92_cu?= =?utf-8?q?datoolkit=5F11=5F6?=
Date: Sun, 20 Mar 2022 20:56:46 +0000
Message-ID: <165021.patch.233408b810cb@nixpkgs.nixlore.dev>
In-Reply-To: <165021@nixpkgs.nixlore.dev>
References: <165021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165021/commits/233408b810cbef3862e5647124e3d298f32b6187
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index 6e6b27c2cf7c..97aabf36e263 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -86,5 +86,5 @@ rec {
     gcc = gcc10; # can bump to 11 along with stdenv.cc
   };
 
-  cudatoolkit_11 = cudatoolkit_11_4;
+  cudatoolkit_11 = cudatoolkit_11_6;
 }
