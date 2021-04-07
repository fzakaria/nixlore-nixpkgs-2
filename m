From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rkdeveloptool: unstable-2019-07-01 -> unstable-2021-02-03, fix build
Date: Wed, 07 Apr 2021 04:31:46 +0000
Message-ID: <118707.c814591923@nixpkgs.nixlore.dev>
In-Reply-To: <118707@nixpkgs.nixlore.dev>
References: <118707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118707#issuecomment-814591923
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118707` at 15b03e1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- rkdeveloptool

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/misc/rkdeveloptool/default.nix:24:5:
```
   |
24 |     license = licenses.gpl2;
   |     ^
```
