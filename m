From: "CrystalGamma" <CrystalGamma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] powerpc64*: use --with-long-double-format=ieee
Date: Fri, 29 Jul 2022 13:48:32 +0000
Message-ID: <170215.c1199308363@nixpkgs.nixlore.dev>
In-Reply-To: <170215@nixpkgs.nixlore.dev>
References: <170215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170215#issuecomment-1199308363
X-GitHub-Login: CrystalGamma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Huh, this solution for long double is much cleaner than the hack I was using locally. I'll try it out as soon as my current upgrade build job finishes.

@tlaurion coreboot on the Talos II? I must have totally missed that … I'll look it up :)

@amjoseph-nixpkgs Do you have the expression for the SPI image posted somewhere?

As for browsers, firefox used to build fine with LTO disabled until it was switched to clang a while back. I wanted to have a look at it a few weeks ago but by then a dependency had broken by way of a segfault in some build.rs which I have no idea how do diagnose.

qtwebengine builds with a certain patch set (which I think I grabbed from Gentoo, I don't remember very well), so maybe chromium will too?
