From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] spike: fix build and tests.
Date: Fri, 12 Mar 2021 07:34:03 +0000
Message-ID: <116010.c797296874@nixpkgs.nixlore.dev>
In-Reply-To: <116010@nixpkgs.nixlore.dev>
References: <116010@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116010#issuecomment-797296874
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm getting a hash mismatch on the patch, as does @r-rmcgibbo.

```
$ nix build https://github.com/lsix/nixpkgs/archive/fix-spike.tar.gz#spike
error: --- Error --- nix-daemon
hash mismatch in fixed-output derivation '/nix/store/1nnc5prry93i7a6z8485s4r333yzvwjd-b3855682c2d744c613d2ffd6b53e3f021ecea4f3.patch.drv':
  specified: sha256-XLfePdE90jQOmXq2pvprk8eaROn+KODk3auU5NDLaaw=
     got:    sha256-1LKj6gGGvmobfYfzvsJg/dRywCtG1jkgscW1Fsm9New=
error: --- Error ----------------------------------------------------------------------------------------------- nix
path '/nix/store/scr2ynhw62mhrlhpd06mymsb04a1mrxc-b3855682c2d744c613d2ffd6b53e3f021ecea4f3.patch' is not valid
```
