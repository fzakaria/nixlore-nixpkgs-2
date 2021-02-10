From: =?utf-8?q?Dani=C3=ABl_de_Kok?= <me@danieldk.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] cudatoolkit_11: cudatoolkit_11_1 -> cudatoolkit_11_2
Date: Wed, 10 Feb 2021 12:35:27 +0000
Message-ID: <112648.patch.18b5919d8124@nixpkgs.nixlore.dev>
In-Reply-To: <112648@nixpkgs.nixlore.dev>
References: <112648@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112648/commits/18b5919d81244770178aea90cd6b6cd06afbba7f
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/cudatoolkit/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/compilers/cudatoolkit/default.nix b/pkgs/development/compilers/cudatoolkit/default.nix
index 5d33ea785804..3c08e9030ffa 100644
--- a/pkgs/development/compilers/cudatoolkit/default.nix
+++ b/pkgs/development/compilers/cudatoolkit/default.nix
@@ -160,5 +160,5 @@ in rec {
     gcc = gcc9;
   };
 
-  cudatoolkit_11 = cudatoolkit_11_1;
+  cudatoolkit_11 = cudatoolkit_11_2;
 }
