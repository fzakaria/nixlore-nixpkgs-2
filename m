From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages_rocm: 4.5.2 -> 5.0.2
Date: Sun, 27 Mar 2022 10:37:27 +0000
Message-ID: <165362.rc835886410@nixpkgs.nixlore.dev>
In-Reply-To: <165362.patch.d4dce8a07be1@nixpkgs.nixlore.dev>
References: <165362@nixpkgs.nixlore.dev> <165362.patch.d4dce8a07be1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165362#discussion_r835886410
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/rocm/default.nix b/pkgs/development/compilers/llvm/rocm/default.nix
> @@ -47,7 +47,7 @@ in rec {
>  
>    compiler-rt = callPackage ./compiler-rt {
>      inherit version llvm;
> -    src = "${src}/compiler-rt";
> +    src = "${src}";

```suggestion
    inherit src;
```
