From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packges.celery: fix build
Date: Tue, 06 Jul 2021 07:28:08 +0000
Message-ID: <129403.c874527866@nixpkgs.nixlore.dev>
In-Reply-To: <129403@nixpkgs.nixlore.dev>
References: <129403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129403#issuecomment-874527866
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129403` at 2468ca4a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flower <https://gist.github.com/a4e651781850308a31309471371aff1e>
- python39Packages.flower <https://gist.github.com/83e0aec4f2edd50ef5b19584f339ed65>

  17 packages built successfully:

- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 129403` at 2468ca4a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build:

- python38Packages.flower <https://gist.github.com/f440710f6afdced64e3e41f71fc0fd54>
- python39Packages.flower <https://gist.github.com/3781ec07890131a5a2d2b934d18a675d>

  17 packages built successfully:

- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- sourcehut.buildsrht
- sourcehut.coresrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/celery/default.nix:45:5:
```
   |
45 |     maintainers = [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
