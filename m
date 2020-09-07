From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Mon, 07 Sep 2020 09:14:42 +0000
Message-ID: <97045.c688188834@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-688188834
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you clarify what the irregularities are?

On Mon, 7 Sep, 2020 at 02:05, Christian Kampka
<notifications@github.com> wrote:
> Cross-building works for the most part, but I found some
> iregularitues with shebangs, eg.
>
> $ nix-build . -A pkgsCross.aarch64-multiplatform.netpbm
> $ head result-bin/bin/ppmquant
> #! /nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash
> -e
> Otherwise, nicely done 👍
>
> —
> You are receiving this because you authored the thread.
> Reply to this email directly, view it on GitHub, or unsubscribe.
>
