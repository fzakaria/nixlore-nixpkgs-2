From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] postgresql: support JIT compilation for version >= 11
Date: Mon, 31 May 2021 18:26:05 +0000
Message-ID: <124804.c851627614@nixpkgs.nixlore.dev>
In-Reply-To: <124804@nixpkgs.nixlore.dev>
References: <124804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124804#issuecomment-851627614
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did a dirty cherry-pick of this to master so I could build it (in <24h) and I get a failure on macos 10.15:
>
> ```
> ...
> gzipping man pages under /nix/store/cyj6isr81b41a7269jzrdc5467xy9zbn-postgresql-11.11-man/share/man/
> strip is /nix/store/9xawf09c90761xkxv8r1b55ja46x4wr3-cctools-binutils-darwin-949.0.1/bin/strip
> patching script interpreter paths in /nix/store/cyj6isr81b41a7269jzrdc5467xy9zbn-postgresql-11.11-man
> output '/nix/store/g4k7qcs7fff5vn34msn8kyq7mmsqyfh2-postgresql-11.11' is not allowed to refer to the following paths:
>   /nix/store/d4p8v32sivk3zj3jklx3irswbwwigxcd-clang-wrapper-7.1.0
> error: build of '/nix/store/rzimpd88ysc69x39m437kx3k9vm2y1aq-postgresql-11.11.drv' failed
> ```
Likely fixable with some of the commits that @marsam mentioned above. I'll try to get to them soon.
