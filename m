From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: extend stripping of .a libraries and .o objects
Date: Wed, 03 Aug 2022 22:51:57 +0000
Message-ID: <184908.c1204560927@nixpkgs.nixlore.dev>
In-Reply-To: <184908@nixpkgs.nixlore.dev>
References: <184908@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184908#issuecomment-1204560927
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Tested stripping on `x86_64-linux` for:
- `stdenv.cc.cc`
- `pkgsCross.mingw32.stdenv.cc.cc`
- `pkgsCross.ppc64.stdenv.cc.cc`
- `pkgsCross.armv7l-hf-multiplatform.stdenv.cc.cc`

All toolchains are still able to link executables and run them. Ready for review.
