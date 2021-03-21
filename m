From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11.libclc: 2019-06-09 -> 11.0.1
Date: Sun, 21 Mar 2021 19:52:10 +0000
Message-ID: <111065.rc598328720@nixpkgs.nixlore.dev>
In-Reply-To: <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
References: <111065@nixpkgs.nixlore.dev> <111065.patch.8da875beee4a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111065#discussion_r598328720
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/libclc/default.nix b/pkgs/development/libraries/libclc/default.nix
> @@ -1,33 +1,30 @@
> [...]
>    clang = llvmPackages.clang;
>    clang-unwrapped = llvmPackages.clang-unwrapped;
>  in
>  
> -stdenv.mkDerivation {
> -  name = "libclc-2019-06-09";
> +stdenv.mkDerivation rec {
> +  name = "libclc";

```suggestion
  pname = "libclc";
```
