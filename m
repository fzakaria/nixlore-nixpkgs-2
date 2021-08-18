From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wesnoth: 1.14.16 -> 1.14.17
Date: Wed, 18 Aug 2021 02:35:17 +0000
Message-ID: <134501.c900766494@nixpkgs.nixlore.dev>
In-Reply-To: <134501@nixpkgs.nixlore.dev>
References: <134501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134501#issuecomment-900766494
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134501` at eb14749c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wesnoth (wesnoth-dev)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/games/wesnoth/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 134501` at eb14749c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- wesnoth (wesnoth-dev)
