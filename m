From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python38Packages.tubeup: 0.0.21 -> 0.0.23
Date: Sun, 14 Feb 2021 23:11:09 +0000
Message-ID: <113162.c778857987@nixpkgs.nixlore.dev>
In-Reply-To: <113162@nixpkgs.nixlore.dev>
References: <113162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113162#issuecomment-778857987
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113162` at 8ace1f29 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built:

- python37Packages.tubeup <https://gist.github.com/85d9304c1623e720886edc62c582d125>
- python38Packages.tubeup <https://gist.github.com/5571b39d824d71f987d97a4bf2bab146>
- python39Packages.tubeup <https://gist.github.com/908030113d5370974baa7533707fdf29>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/tubeup/default.nix:35:5:
```
   |
35 |     license = licenses.gpl3;
   |     ^
```
