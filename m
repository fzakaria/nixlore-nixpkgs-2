From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [staging] treewide: cmake buildInputs to nativeBuildInputs, minor cleanups
Date: Thu, 31 Dec 2020 13:56:04 +0000
Message-ID: <108022.c752964339@nixpkgs.nixlore.dev>
In-Reply-To: <108022@nixpkgs.nixlore.dev>
References: <108022@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108022#issuecomment-752964339
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 108022` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  7 packages marked as broken and skipped:

- belcard
- belle-sip
- belr
- bzrtp
- holdingnuts
- lime
- ortp

  1 package failed to build:

- xskat

  6 packages built:

- ddate
- ebook_tools
- http-getter
- jumanpp
- ninvaders
- rkrlv2

xskat:

  make depend                                                                                                                                                                                 gccmakedep  --   -I/nix/store/hfz6mb5cyw3if05iqz69fcyi4wj0mfj9-xorg-cf-files-1.0.6/include    -D__x86_64__ -D__DARWIN__                                 -DNO_ALLOCA -DCSRG_BASED      -DDEFAULT_LANGUAGE=\"english\" -DDEFAULT_IRC_SERVER=\"irc.fu-berlin.de\"   -- skat.c ramsch.c null.c bitmaps.c xio.c xdial.c irc.c text.c                                                         make: gccmakedep: No such file or directory                                                                                                                                                 make: *** [Makefile:918: depend] Error 127
