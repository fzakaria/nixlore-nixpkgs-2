From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] klee: 2.2 -> 2.3
Date: Thu, 07 Jul 2022 12:12:00 +0000
Message-ID: <180466.rc915799530@nixpkgs.nixlore.dev>
In-Reply-To: <180466.patch.fb33c829c63e@nixpkgs.nixlore.dev>
References: <180466@nixpkgs.nixlore.dev> <180466.patch.fb33c829c63e@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180466#discussion_r915799530
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/logic/klee/klee-uclibc.nix b/pkgs/applications/science/logic/klee/klee-uclibc.nix
> @@ -23,28 +24,30 @@ let
> [...]
>    nativeBuildInputs = [
> -    clang_9
> -    llvmPackages_9.llvm
> +    clang
> +    llvmPackages_11.llvm
>      python3
>      which
> +    curl

```suggestion
    clang
    curl
    llvmPackages_11.llvm
    python3
    which
```
