From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gcc: tighten condition for inhibit_libc=true
Date: Wed, 04 Oct 2023 20:27:03 +0000
Message-ID: <241206.c1747590196@nixpkgs.nixlore.dev>
In-Reply-To: <241206@nixpkgs.nixlore.dev>
References: <241206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/241206#issuecomment-1747590196
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Rebuilds caused by
![nixpkgs_issue___screenshot_2023-10-04_22-53-28_123426745](https://github.com/NixOS/nixpkgs/assets/56650223/48c7d624-35cf-4fac-a1e3-d63c7bc45c1b)


The conditional was added in https://github.com/nixos/nixpkgs/commit/ea8e1240009ed947066387fd8fd17e481c7ec480 https://github.com/NixOS/nixpkgs/pull/182666

No diff in `pkgsLLVM.hello`


`pkgsCross.aarch64-multiplatform.hello` no longer has `inhibit_libc=true`


```
rnix-lsp
pkgsCross.aarch64-multiplatform.hello
pkgsCross.aarch64-multiplatform.pkgsLLVM.stdenv.cc
```

work
