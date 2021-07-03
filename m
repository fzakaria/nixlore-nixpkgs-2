From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blas-reference: 3.8.0 -> 3.10.0
Date: Sat, 03 Jul 2021 18:11:20 +0000
Message-ID: <129060.c873447692@nixpkgs.nixlore.dev>
In-Reply-To: <129060@nixpkgs.nixlore.dev>
References: <129060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129060#issuecomment-873447692
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> On macos 10.15:
> 
> ```
> builder for '/nix/store/n81ykbrsbzg9z3gqqri82ydaa2zh8dn0-blas-3.10.0.drv' failed with exit code 1; last 10 log lines:
>   a - zhemm.o
>   a - zherk.o
>   a - zher2k.o
>   a - lsame.o
>   a - xerbla.o
>   a - xerbla_array.o
>   ranlib libblas.a
>   installing
>   post-installation fixup
>   error: install_name_tool: input file: /nix/store/j45979wqj7fngbxm2l692sqlh86r5x4q-blas-3.10.0/lib/libblas.so.3.10.0 is not a Mach-O file
> ```

Can you check what this file actually is? Tipp with `nix-build --keep-failed`
