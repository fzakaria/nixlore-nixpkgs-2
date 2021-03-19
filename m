From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.jupyter_console: 6.2.0 -> 6.3.0
Date: Fri, 19 Mar 2021 03:54:30 +0000
Message-ID: <116815.c802531925@nixpkgs.nixlore.dev>
In-Reply-To: <116815@nixpkgs.nixlore.dev>
References: <116815@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116815#issuecomment-802531925
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116815` at 5dda0ad9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- python38Packages.skein
- python39Packages.skein

  7 packages built successfully:

- python38Packages.ansible-kernel <https://gist.github.com/4b7f06b276a5f0d170afe9cf6acf2cff>
- python38Packages.jupyter <https://gist.github.com/bb9f51b58e2725de66a1b128eec3b7f7>
- python38Packages.jupyter_console <https://gist.github.com/0279035b6a25ad1400297b1b6e4ee110>
- python38Packages.vega <https://gist.github.com/522b7afe9419ba44115d29e9b196fd35>
- python39Packages.jupyter <https://gist.github.com/be8a3144fd51c974c14ea557e7960b8a>
- python39Packages.jupyter_console <https://gist.github.com/34521486a3871ad840edb7bf134d0796>
- python39Packages.vega <https://gist.github.com/2431622b23f661827e5cf66d8910fc86>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/jupyter_console/default.nix:40:3:
```
   |
40 |   meta = {
   |   ^
```
