From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: revert "do not install sys-include headers for cross-compilers."
Date: Wed, 26 Jul 2023 19:25:07 +0000
Message-ID: <245550.r1548445989@nixpkgs.nixlore.dev>
In-Reply-To: <245550@nixpkgs.nixlore.dev>
References: <245550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245550#pullrequestreview-1548445989
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This is a very good idea.  Especially because the conditional can't be known at eval-time, so this `if-then-fi` can't be lifted into Nix code.

I will merge this as soon as my rebuilds complete.

Building on:
- [x] `x86_64-linux`
- [x] `powerpc64le-linux`
- [x] `aarch64-linux` (cross from `x86_64-linux`)
- [x] `mips64el-linux` mixed `n32`/`64` (cross from `x86_64-linux`)

Also built:
- [ ] `pkgs.tests.cross.sanity` (almost finished)

Reviewed-by: ghost <ghost@users.noreply.github.com>
