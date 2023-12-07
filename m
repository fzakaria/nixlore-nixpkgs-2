From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_17: init
Date: Thu, 07 Dec 2023 01:08:46 +0000
Message-ID: <258614.rc1418177931@nixpkgs.nixlore.dev>
In-Reply-To: <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
References: <258614@nixpkgs.nixlore.dev> <258614.patch.d6d5c8a14e32@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258614#discussion_r1418177931
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/llvm/common/lldb.nix b/pkgs/development/compilers/llvm/common/lldb.nix
> @@ -99,7 +100,7 @@ stdenv.mkDerivation (rec {
>  
>    hardeningDisable = [ "format" ];
>  
> -  cmakeFlags = [
> +  cmakeFlags = pkgs.cmakeFlags or [] ++ [

```suggestion
  cmakeFlags = [
```
