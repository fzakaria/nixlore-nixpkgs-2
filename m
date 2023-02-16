From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] arpack: 3.8.0 -> 3.9.1
Date: Thu, 16 Feb 2023 08:42:39 +0000
Message-ID: <216404.c1432715768@nixpkgs.nixlore.dev>
In-Reply-To: <216404@nixpkgs.nixlore.dev>
References: <216404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216404#issuecomment-1432715768
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ```
> error: builder for '/nix/store/yrh6i790xryskdh72cpks4pyj5nmqsg3-hyp2mat-0.0.18.drv' failed with exit code 1;
>        last 10 log lines:
>        > checking if g++ supports -c -o file.o... (cached) yes
>        > checking whether the g++ linker (ld -m elf_x86_64) supports shared libraries... yes
>        > checking dynamic linker characteristics... (cached) GNU/Linux ld.so
>        > checking how to hardcode library paths into programs... immediate
>        > checking for hpdf.h... yes
>        > checking for sqrt in -lm... yes
>        > checking for deflate in -lz... yes
>        > checking for png_read_info in -lpng... yes
>        > checking for HPDF_New in -lhpdf... no
>        > configure: error: libhpdf library not foun
> ```

That seems unrelated to the arpack update?
