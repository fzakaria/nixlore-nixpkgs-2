From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] netbsd.sys: fix build
Date: Sun, 18 Apr 2021 15:50:43 +0000
Message-ID: <119793.c822013382@nixpkgs.nixlore.dev>
In-Reply-To: <119793@nixpkgs.nixlore.dev>
References: <119793@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119793#issuecomment-822013382
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Sound okay to you?

Sure, don't see why we necessarily need the NetBSD kernel on Linux…

FWIW, `pkgsCross.x86_64-netbsd.netbsd.sys` builds for me as well. `pkgsCross.x86_64-netbsd-llvm.netbsd.sys` chokes on `csu`, something we should tackle somewhere else (if feasible).

`uudecode` also compiles with the native linux `stdenv`.

No real comments from my side.
