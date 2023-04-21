From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] isl: Fix isl 0.20 on riscv due to out of date config.guess
Date: Fri, 21 Apr 2023 18:02:54 +0000
Message-ID: <227383.r1396204066@nixpkgs.nixlore.dev>
In-Reply-To: <227383@nixpkgs.nixlore.dev>
References: <227383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227383#pullrequestreview-1396204066
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

@kangaroo, thank you for taking the time (and doing the rebuilds) to track this down and fixing it.  This is the right solution for this kind of problem.

@vcunat, is it okay to merge this to `staging`?

Built on:
- [x] `x86_64-linux`
- [x] `powerpc64le-linux`
- [x] `aarch64-linux`
- [x] `mips64el-linux` (cross from `x86_64-linux`)

Reviewed-by: ghost <ghost@users.noreply.github.com>
