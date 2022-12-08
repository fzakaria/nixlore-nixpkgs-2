From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/16] stdenv: support opt-in __structuredAttrs
Date: Thu, 08 Dec 2022 00:01:22 +0000
Message-ID: <175649.c1341774637@nixpkgs.nixlore.dev>
In-Reply-To: <175649@nixpkgs.nixlore.dev>
References: <175649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175649#issuecomment-1341774637
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

the gcc's need fixes for structuredAttrs (probably just moving stuff to the env attrset)
```
gcc> ../../gcc-11.3.0/gcc/lto-compress.c:34:10: fatal error: zlib.h: No such file or directory
gcc>    34 | #include <zlib.h>
gcc>       |          ^~~~~~~~
```
that's a bit of a bigger job so let's do it in a separate pr
