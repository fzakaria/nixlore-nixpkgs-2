From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] angband: 4.2.2 -> 4.2.3
Date: Mon, 02 Aug 2021 03:08:24 +0000
Message-ID: <132372.c890677243@nixpkgs.nixlore.dev>
In-Reply-To: <132372@nixpkgs.nixlore.dev>
References: <132372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132372#issuecomment-890677243
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132372` at a7ca4929 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- angband

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/angband/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
