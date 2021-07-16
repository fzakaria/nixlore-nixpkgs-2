From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pantheon.elementary-terminal: 5.5.2 -> 6.0.0
Date: Fri, 16 Jul 2021 16:36:38 +0000
Message-ID: <130374.c881575894@nixpkgs.nixlore.dev>
In-Reply-To: <130374@nixpkgs.nixlore.dev>
References: <130374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130374#issuecomment-881575894
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130374` at 64bbb787 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pantheon.elementary-terminal <https://gist.github.com/62ead2f702b019a794de091989ea7f55>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 130374` at 64bbb787 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- pantheon.elementary-terminal <https://gist.github.com/83fb2258ddd783f17e69957224792dfa>

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/desktops/pantheon/apps/elementary-terminal/default.nix:82:5:
```
   |
82 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/desktops/pantheon/apps/elementary-terminal/default.nix:84:5:
```
   |
84 |     maintainers = pantheon.maintainers;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/desktops/pantheon/apps/elementary-terminal/default.nix:4:3:
```
  |
4 | , fetchpatch
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
