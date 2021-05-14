From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonnet: 2.4.0 -> 2.5.2
Date: Fri, 14 May 2021 03:21:37 +0000
Message-ID: <122943.c840978870@nixpkgs.nixlore.dev>
In-Reply-To: <122943@nixpkgs.nixlore.dev>
References: <122943@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122943#issuecomment-840978870
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122943` at 415f0de3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.pythonnet <https://gist.github.com/b1121e4ae3b19659479f1b3c79829160>
- python39Packages.pythonnet <https://gist.github.com/e52bd0444f82bc29a630047e118c95ce>

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pythonnet/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122943` at 415f0de3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.pythonnet
- python39Packages.pythonnet

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/pythonnet/default.nix:5:3:
```
  |
5 | , python
  |   ^
```
