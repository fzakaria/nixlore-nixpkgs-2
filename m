From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] [staging] gfortran: default to same gcc version as stdenv
Date: Mon, 27 Dec 2021 19:47:58 +0000
Message-ID: <148539.c1001717719@nixpkgs.nixlore.dev>
In-Reply-To: <148539@nixpkgs.nixlore.dev>
References: <148539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148539#issuecomment-1001717719
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Note that the gcc patch for riscv 0d1750e9c041fa24752adb128625fee0952a6086 is only included by gcc 10 and 11. Thus on riscv platforms, current `gfortran` using gcc9 will suffer from sysdir issues.
I'd also think we should bump the default one.
