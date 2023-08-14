From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/15] glibcCross: use a libgcc built separately from gcc
Date: Mon, 14 Aug 2023 22:04:35 +0000
Message-ID: <247900.c1678138992@nixpkgs.nixlore.dev>
In-Reply-To: <247900@nixpkgs.nixlore.dev>
References: <247900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247900#issuecomment-1678138992
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Building `pkgsCross.armv7l-hf-multiplatform.glibc` fails ([full build log](https://gist.githubusercontent.com/Majiir/704c3a0df4ed615ed30641cfb1b4b47e/raw/a98cf2795426151a04af0c0c927a887d24f04dc0/gistfile0.txt)):

Thanks for catching this, @Majiir.

- Fix is in 322acc7
- Regression test for `armv7hf` is in ac86ffc (so I don't miss this again)
