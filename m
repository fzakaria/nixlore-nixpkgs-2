From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.emcee: 3.1.0 -> 3.1.1
Date: Tue, 24 Aug 2021 17:15:52 +0000
Message-ID: <135507.c904828474@nixpkgs.nixlore.dev>
In-Reply-To: <135507@nixpkgs.nixlore.dev>
References: <135507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135507#issuecomment-904828474
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135507` at 5086f1dc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.arviz <https://gist.github.com/a5c532a19a07a1aad53ffa0f4e3e0568>
- python38Packages.pymc3 <https://gist.github.com/ccf200c40e8bb259400d7e6a733b5c92>
- python39Packages.arviz <https://gist.github.com/ff064c45ab762f4e747d96713de24b1d>
- python39Packages.pymc3 <https://gist.github.com/bccd9e300fef5288d0c44d6e91d77027>

  4 packages built successfully:

- python38Packages.emcee
- python38Packages.gpyopt
- python39Packages.emcee
- python39Packages.gpyopt

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/emcee/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135507` at 5086f1dc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build:

- python38Packages.arviz <https://gist.github.com/3b0c8e4b22fe5b2befb9fd5d5aeab0a2>
- python38Packages.pymc3 <https://gist.github.com/37458f228e2f60a790f2e90a022c9b74>
- python39Packages.arviz <https://gist.github.com/2a2f037624221808cfae5afa2a2bcea1>
- python39Packages.pymc3 <https://gist.github.com/eb8dbe1b785e6b71253c2b6a43ca95ef>

  4 packages built successfully:

- python38Packages.emcee
- python38Packages.gpyopt
- python39Packages.emcee
- python39Packages.gpyopt

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/emcee/default.nix:40:5:
```
   |
40 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
