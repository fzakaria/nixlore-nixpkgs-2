From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.progressbar2: 3.53.2 -> 3.53.3
Date: Wed, 15 Sep 2021 12:00:42 +0000
Message-ID: <137995.c919955844@nixpkgs.nixlore.dev>
In-Reply-To: <137995@nixpkgs.nixlore.dev>
References: <137995@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137995#issuecomment-919955844
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137995` at 9c7aa4b8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- truvari

  6 packages failed to build:

- python38Packages.angr <https://gist.github.com/ee08e0abaacfd9629cef566120786d4e>
- python38Packages.angrop <https://gist.github.com/903cec54dc9df0b1e026fcc9e8b3545d>
- python38Packages.gradient <https://gist.github.com/d3f6276e7bfc5578243febbebe6a4553>
- python39Packages.angr <https://gist.github.com/8cc225d86bffd720aebacb459b0d26a8>
- python39Packages.angrop <https://gist.github.com/b7329b21b1f3f50fe7219ad6aac8e514>
- python39Packages.gradient <https://gist.github.com/c44f7a24d7d23cfdb13259ab717bc3fb>

  2 packages skipped due to time constraints:

- python38Packages.baselines
- python39Packages.baselines

  3 packages built successfully:

- portmod
- python38Packages.progressbar2
- python39Packages.progressbar2

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/progressbar2/default.nix:2:3:
```
  |
2 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 137995` at 9c7aa4b8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.gradient <https://gist.github.com/353a114b58e879b4726c299bbbadc56e>
- python39Packages.gradient <https://gist.github.com/5dd2725023d9c6d71bb773feb77f1cdb>

  2 packages skipped due to time constraints:

- python38Packages.baselines
- python39Packages.baselines

  8 packages built successfully:

- portmod
- python38Packages.angr
- python38Packages.angrop
- python38Packages.progressbar2
- python39Packages.angr
- python39Packages.angrop
- python39Packages.progressbar2
- truvari

  1 suggestion:

- warning: unused-argument

Unused argument: `python`.
Near pkgs/development/python-modules/progressbar2/default.nix:2:3:
```
  |
2 | , python
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
