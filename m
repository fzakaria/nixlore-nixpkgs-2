From: "TheSirC" <TheSirC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Gnum4 blocks package build on armv7 architectures
Date: Wed, 18 Jan 2023 19:18:55 +0000
Message-ID: <211120.c1387632711@nixpkgs.nixlore.dev>
In-Reply-To: <211120@nixpkgs.nixlore.dev>
References: <211120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211120#issuecomment-1387632711
X-GitHub-Login: TheSirC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

"Funny" enough, with this patch it is one of the dependencies (`zlib`) of `file` is failing with :
```console
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/3yhi12pgsmv2dz0x2ialvjw51lnv4jw8-zlib-1.2.13.tar.gz
       > source root is zlib-1.2.13
       > setting SOURCE_DATE_EPOCH to timestamp 1665637615 of file zlib-1.2.13/zlib.h
       > patching sources
       > configuring
       > configure flags: --prefix=/nix/store/6kp535mzdkbipnnwsabi89pzqdb5bx8r-zlib-1.2.13 --static --shared
       > /nix/store/irpiwq1zc4m0gpjfn0jnk1n8d2wm6fb5-bootstrap-stage1-stdenv-linux/setup: ./configure: /bin/sh: bad interpreter: No such file or directory
```
