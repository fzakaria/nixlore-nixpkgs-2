From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] Bump gcc to gcc10 and binutils to 2.34
Date: Mon, 23 Nov 2020 21:33:12 +0000
Message-ID: <89793.rc529010328@nixpkgs.nixlore.dev>
In-Reply-To: <89793@nixpkgs.nixlore.dev>
References: <89793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89793#discussion_r529010328
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/development/libraries/gdbm/default.nix b/pkgs/development/libraries/gdbm/default.nix
> @@ -9,6 +9,11 @@ stdenv.mkDerivation rec {
>      sha256 = "1p4ibds6z3ccy65lkmd6lm7js0kwifvl53r0fd759fjxgr917rl6";
>    };
>  
> +  patches = [
> +    # Taken from https://bugs.gentoo.org/705898
> +    ./gdbm-1.18.1-gcc10.patch
> +  ];
> +

```
Automatic merge went well; stopped before committing as requested
error: attribute 'patches' at /home/jon/.cache/nixpkgs-review/pr-89793/nixpkgs/pkgs/development/libraries/gdbm/default.nix:19:3 already defined at /home/jon/.cache/nixpkgs-review/pr-89793/nixpkgs/pkgs/development/libraries/gdbm/default.nix:12:3
(use '--show-trace' to show detailed location information)
```
