From: "blitz" <blitz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: improve cross compilation with clang
Date: Tue, 16 Feb 2021 18:54:19 +0000
Message-ID: <113225.c780047356@nixpkgs.nixlore.dev>
In-Reply-To: <113225@nixpkgs.nixlore.dev>
References: <113225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113225#issuecomment-780047356
X-GitHub-Login: blitz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mroi The [kernel documentation(]https://www.kernel.org/doc/html/latest/kbuild/llvm.html) also mentions setting these:

```
make CC=clang LD=ld.lld AR=llvm-ar NM=llvm-nm STRIP=llvm-strip \
  OBJCOPY=llvm-objcopy OBJDUMP=llvm-objdump READELF=llvm-readelf \
  HOSTCC=clang HOSTCXX=clang++ HOSTAR=llvm-ar HOSTLD=ld.lld
```

Do you know why this is not necessary?

Btw, Linux 5.4 still builds happily on NixOS.
