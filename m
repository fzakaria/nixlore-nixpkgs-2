From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] setup-hooks/separate-debug-info.sh: don't inhibit strip hook
Date: Thu, 11 Aug 2022 07:53:15 +0000
Message-ID: <185537.c1211660900@nixpkgs.nixlore.dev>
In-Reply-To: <185537@nixpkgs.nixlore.dev>
References: <185537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185537#issuecomment-1211660900
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tested a few cross-compilers and native compilers: `pkgsCross.mingw32.re2c`, `pkgsCross.ppc64.re2c`, `pkgsMusl.re2c`, pkgsLLVM.re2c`. Did a light build of my whole system.

Let's give it a try. Worst case we can revert it.
