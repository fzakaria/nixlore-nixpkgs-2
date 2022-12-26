From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld.gold is missing for `pkgsCross.riscv64.buildPackages.bintools`
Date: Mon, 26 Dec 2022 12:43:47 +0000
Message-ID: <207672.c1365143412@nixpkgs.nixlore.dev>
In-Reply-To: <207672@nixpkgs.nixlore.dev>
References: <207672@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207672#issuecomment-1365143412
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at https://sourceware.org/git/?p=binutils-gdb.git;a=blob;f=gold/configure.tgt;h=d6ea06c8b1ae84b2621263e94a0ef7511b1099a0;hb=HEAD `gold` is not supported on riscv64.

https://sourceware.org/PR27035 tracks it upstream. I don't expect progress implementing the support any time soon.
