From: "glittershark" <glittershark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: python36Packages.scipy: segmentation fault when running tests
Date: Mon, 26 Oct 2020 17:30:57 +0000
Message-ID: <92458.c716707562@nixpkgs.nixlore.dev>
In-Reply-To: <92458@nixpkgs.nixlore.dev>
References: <92458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92458#issuecomment-716707562
X-GitHub-Login: glittershark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe the fix is contained in:
> [xianyi/OpenBLAS#2729](https://github.com/xianyi/OpenBLAS/pull/2729)
> and upstream tracking issue is:
> [xianyi/OpenBLAS#2728](https://github.com/xianyi/OpenBLAS/issues/2728)
> and Debian issue:
> [bugs.debian.org/cgi-bin/bugreport.cgi?bug=966463](https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=966463)

Opened https://github.com/NixOS/nixpkgs/pull/101780 to bump openblas to a version with that fix
