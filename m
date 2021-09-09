From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains: 2021.2 -> 2021.2.1
Date: Thu, 09 Sep 2021 23:35:12 +0000
Message-ID: <137205.c916511057@nixpkgs.nixlore.dev>
In-Reply-To: <137205@nixpkgs.nixlore.dev>
References: <137205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137205#issuecomment-916511057
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137205` at 4532018f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built successfully:

- jetbrains.clion
- jetbrains.datagrip
- jetbrains.goland
- jetbrains.idea-community
- jetbrains.idea-ultimate
- jetbrains.mps
- jetbrains.phpstorm
- jetbrains.pycharm-community
- jetbrains.pycharm-professional
- jetbrains.rider
- jetbrains.ruby-mine
- jetbrains.webstorm

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:170:9:
```
    |
170 |         maintainers = with maintainers; [ ];
    |         ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/jetbrains/default.nix:66:9:
```
   |
66 |         maintainers = with maintainers; [ ];
   |         ^
```
--------

Result of `nixpkgs-review pr 137205` at 4532018f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build:

- jetbrains.clion <https://gist.github.com/12d81fa2064d71ad02f83db0385db568>
- jetbrains.datagrip <https://gist.github.com/7436ab266e19076eb7c0c037d121c7ec>
- jetbrains.goland <https://gist.github.com/df5ae10c444fd537e55369712e2970a2>
- jetbrains.mps <https://gist.github.com/16315cb65bbe25f1e2e7212d4688e94c>
- jetbrains.phpstorm <https://gist.github.com/d10b252c600c3eb9510f214639014848>
- jetbrains.pycharm-community <https://gist.github.com/65b0b8110e9c7c82408ef19bd6294025>
- jetbrains.pycharm-professional <https://gist.github.com/8dcb1c0543e62c3403c7afaa3cfe6888>
- jetbrains.rider <https://gist.github.com/2b4b206fc89ce5b24823b0282defa8f9>
- jetbrains.ruby-mine <https://gist.github.com/f95508aa2516c01bc8869c20fbfa18d9>
- jetbrains.webstorm <https://gist.github.com/60d4eb991aeda4a27a9452276ff386f8>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
