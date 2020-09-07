From: "kampka" <kampka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/5]_netpbm:_10.89.1_=E2=86=92_10.91.2?=
Date: Mon, 07 Sep 2020 09:05:40 +0000
Message-ID: <97045.c688182854@nixpkgs.nixlore.dev>
In-Reply-To: <97045@nixpkgs.nixlore.dev>
References: <97045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97045#issuecomment-688182854
X-GitHub-Login: kampka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Cross-building works for the most part, but I found some iregularitues with shebangs, eg.

```
$ nix-build . -A pkgsCross.aarch64-multiplatform.netpbm
$ head result-bin/bin/ppmquant                                                               
#! /nix/store/j206pskg2yzyla1cnfrb9kb5n5bfvjgm-bash-4.4-p23/bin/bash -e
```

Otherwise, nicely done :+1:
