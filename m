From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stockfish: darwin build support
Date: Fri, 12 Feb 2021 22:14:51 +0000
Message-ID: <112943.c778483980@nixpkgs.nixlore.dev>
In-Reply-To: <112943@nixpkgs.nixlore.dev>
References: <112943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112943#issuecomment-778483980
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112943` at d1b8249e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- stockfish <https://gist.github.com/f7a9fd0b8ba0924c95dcb2000d0f328d>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/stockfish/default.nix:59:5:
```
   |
59 |     license = licenses.gpl2;
   |     ^
```
