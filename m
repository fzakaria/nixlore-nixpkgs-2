From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] ldc: bump; dmd: bump, fix on Darwin, cleanup
Date: Sun, 21 Aug 2022 22:28:15 +0000
Message-ID: <185507.rc950908292@nixpkgs.nixlore.dev>
In-Reply-To: <185507.patch.9695c4ee8d1d@nixpkgs.nixlore.dev>
References: <185507@nixpkgs.nixlore.dev> <185507.patch.9695c4ee8d1d@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185507#discussion_r950908292
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/compilers/dmd/default.nix b/pkgs/development/compilers/dmd/default.nix
> @@ -109,98 +114,118 @@ stdenv.mkDerivation rec {
> [...]
>      rm dmd/test/runnable/gdb4149.d
>      rm dmd/test/runnable/gdb4181.d
> +  ''
>  
> -    # Grep'd string changed with gdb 12
> +  # Grep'd string changed with gdb 12
> +  + ''
>      substituteInPlace druntime/test/exceptions/Makefile \

```suggestion
    rm dmd/test/runnable/gdb4181.d

    # Grep'd string changed with gdb 12
    substituteInPlace druntime/test/exceptions/Makefile \
```
