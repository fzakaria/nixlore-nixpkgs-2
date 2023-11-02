From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] llvmPackages: 11 -> 16 on Darwin and Linux
Date: Thu, 02 Nov 2023 16:23:47 +0000
Message-ID: <241692.c1791060836@nixpkgs.nixlore.dev>
In-Reply-To: <241692@nixpkgs.nixlore.dev>
References: <241692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241692#issuecomment-1791060836
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've looking at a couple of regressions from this:

- pkgsCross.x86_64-freebsd.stdenv can no longer build, due to compiler-rt failing
- spirv-llvm-translator no longer cross compiles

I'd appreciate any help anybody could give.  Usually I'd try bisecting LLVM, but the GNU install dirs patches make inter-version bisects of LLVM quite difficult.
