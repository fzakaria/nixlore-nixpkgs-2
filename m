From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_git.*: Bump to newer commit
Date: Thu, 17 Feb 2022 20:01:21 +0000
Message-ID: <154465.c1043368243@nixpkgs.nixlore.dev>
In-Reply-To: <154465@nixpkgs.nixlore.dev>
References: <154465@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154465#issuecomment-1043368243
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can we merge this now so that we can package [LLVM 14.0.0-rc1](https://github.com/llvm/llvm-project/releases/tag/llvmorg-14.0.0-rc1)? (Probably makes sense to pick a revision that doesn't require additional changes for 14.0.0-rc1 (e.g., that exact revision or the commit where LLVM 14 was branched off from master) but maybe that's already the case for the current revision.)

I'm a bit late as it looks like it's already required for Chromium M99 which will be released on Mar 1.
Currently the build generates a binary that fails due to "Program received signal SIGILL, Illegal instruction." I haven't looked into that yet but a newer LLVM version could(/should) fix it. IIRC relevant links are:
- https://bugs.chromium.org/p/chromium/issues/detail?id=1273966
- https://reviews.llvm.org/D115015
- https://bugs.chromium.org/p/chromium/issues/detail?id=1269407
