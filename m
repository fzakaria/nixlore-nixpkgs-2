From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Thu, 21 Oct 2021 18:41:16 +0000
Message-ID: <142301.c948901348@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-948901348
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Now that the dependencies failing errors also pop up, argon2_cffi is failing: `armv6l-unknown-linux-gnueabihf-gcc: error: unrecognized command-line option ‘-msse2’`
>
> I wrote a patch to not build with that flag when cross-compiling, but now it's failing with this:
>
> ```
> > extras/libargon2/src/blake2/blamka-round-opt.h:23:10: fatal error: emmintrin.h: No such file or directory
>        >    23 | #include <emmintrin.h>
>        >       |          ^~~~~~~~~~~~~
> ```
>
> I'm pretty clueless, anyone got an idea?

this is useful for finding out what package a file is in https://github.com/bennofs/nix-index
