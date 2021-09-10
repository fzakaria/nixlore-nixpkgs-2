From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.progressbar2: 3.53.1 -> 3.53.2
Date: Fri, 10 Sep 2021 17:56:25 +0000
Message-ID: <137283.c917099163@nixpkgs.nixlore.dev>
In-Reply-To: <137283@nixpkgs.nixlore.dev>
References: <137283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137283#issuecomment-917099163
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137283` at 895592ae run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- truvari

  7 packages failed to build:

- portmod <https://gist.github.com/b8089ec49e06f0a4f8d8166360bb7547>
- python38Packages.angr <https://gist.github.com/1e672956b3ea67e36c48ead32feead42>
- python38Packages.angrop <https://gist.github.com/e5da74c94782c548145eb8fa5dc5a15c>
- python38Packages.gradient <https://gist.github.com/e792387cbd7b80fa3854166260b02e36>
- python39Packages.angr <https://gist.github.com/1de8b9711e6c910625dcb5c2007d01f9>
- python39Packages.angrop <https://gist.github.com/c439004474587e681db7196daadb3c6a>
- python39Packages.gradient <https://gist.github.com/50048a88c34625c2dc968fd9404e09f3>

  2 packages skipped due to time constraints:

- python38Packages.baselines
- python39Packages.baselines

  2 packages built successfully:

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

Result of `nixpkgs-review pr 137283` at 895592ae run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- portmod <https://gist.github.com/9b284c0c03e19bd2da3263b85c699566>
- python38Packages.gradient <https://gist.github.com/35a6e921920fe175bcaae0214ddc9c2a>
- python39Packages.gradient <https://gist.github.com/d7ee3419168c19370d62900f75dd5f0d>

  2 packages skipped due to time constraints:

- python38Packages.baselines
- python39Packages.baselines

  7 packages built successfully:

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
