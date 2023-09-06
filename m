From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cc-wrapper: fix linking against GCC libs for non-GCC
Date: Wed, 06 Sep 2023 22:58:08 +0000
Message-ID: <192459.c1709232633@nixpkgs.nixlore.dev>
In-Reply-To: <192459@nixpkgs.nixlore.dev>
References: <192459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192459#issuecomment-1709232633
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nix shell .#pkgsCross.aarch64-multiplatform.buildPackages.clang -c aarch64-unknown-linux-gnu-c++ foo.cpp && , objdump -p a.out`

```
RUNPATH              /nix/store/n5x54i1rjr3iv6pz0qpqhdf0dz81kcsm-glibc-aarch64-unknown-linux-gnu-2.37-8/lib:/nix/store/5xidnp2v3gah5ignsf0indwzdb9a0v4f-aarch64-unknown-
linux-gnu-stage-final-gcc-12.3.0-lib/aarch64-unknown-linux-gnu/lib:/nix/store/xvfrqbh785vzxmvgwly8qlkc4glld9id-aarch64-unknown-linux-gnu-stage-final-gcc-12.3.0-libgcc/lib
```
