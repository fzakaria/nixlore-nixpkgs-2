From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskell.compiler.ghc94: 9.4.4 -> 9.4.5
Date: Thu, 20 Apr 2023 15:57:05 +0000
Message-ID: <227293.c1516577601@nixpkgs.nixlore.dev>
In-Reply-To: <227293@nixpkgs.nixlore.dev>
References: <227293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227293#issuecomment-1516577601
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```diff
--- pkgs/development/compilers/ghc/9.4.4.nix	2023-04-07 12:43:14.925903790 +0200
+++ pkgs/development/compilers/ghc/9.4.5.nix	2023-04-20 15:19:01.688124715 +0200
@@ -177,12 +177,12 @@
 assert stdenv.targetPlatform.isDarwin -> buildTargetLlvmPackages.clang == llvmPackages.clang;
 
 stdenv.mkDerivation (rec {
-  version = "9.4.4";
+  version = "9.4.5";
   pname = "${targetPrefix}ghc${variantSuffix}";
 
   src = fetchurl {
     url = "https://downloads.haskell.org/ghc/${version}/ghc-${version}-src.tar.xz";
-    sha256 = "e8cef25a6ded1531cda7a90488d0cfb6d780657d16636daa59430be030cd67e2";
+    sha256 = "6256cf9caf6d6dc7b611dcfbb247df2d528e85aa39d22a698e870e5a590e8601";
   };
 
   enableParallelBuilding = true;
```
