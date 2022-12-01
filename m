From: "vs49688" <vs49688@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bintools-wrapper: add dlltool, dllwrap, windmc, and windres
Date: Thu, 01 Dec 2022 22:34:30 +0000
Message-ID: <203550.c1334533157@nixpkgs.nixlore.dev>
In-Reply-To: <203550@nixpkgs.nixlore.dev>
References: <203550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203550#issuecomment-1334533157
X-GitHub-Login: vs49688
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I agree installing all possible tools is reasonable. LGTM.
> 
> Looking at `binutils-unwrapped-all-targets` it installs the following:
> 
> > addr2line  ar  as  c++filt  coffdump  dlltool  dllwrap  dwp  elfedit  gprof  ld  ld.bfd  ld.gold  nm  objcopy  objdump  ranlib  readelf  size  srconv  strings  strip  sysdump  windmc  windres
> 
> You might want to throw `dlltool dllwrap` into the mix as well.

Ah, I missed those. I'll update it after $dayjob.
