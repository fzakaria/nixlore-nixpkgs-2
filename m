From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: always enable inhibit_libc=true for --without-headers builds
Date: Sun, 24 Jul 2022 13:45:25 +0000
Message-ID: <182666.c1193321635@nixpkgs.nixlore.dev>
In-Reply-To: <182666@nixpkgs.nixlore.dev>
References: <182666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182666#issuecomment-1193321635
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ready.

Fixed: `pkgsLLVM.hello` on `x86_64-linux`.
Tested (still works): `hello`, `pkgsCross.powernv.stdenv.cc`, `pkgsCross.powernv.gcc`, `pkgsCross.mingw32.re2c`, `pkgsCross.or1k.stdenv.cc` on `x86_64-linux`.
Tested (still works): `hello`, `pkgsCross.powernv.stdenv.cc`, `pkgsCross.powernv.gcc`
