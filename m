From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.pyaml: 20.4.0 -> 21.8.3
Date: Thu, 26 Aug 2021 00:29:36 +0000
Message-ID: <135680.c905966044@nixpkgs.nixlore.dev>
In-Reply-To: <135680@nixpkgs.nixlore.dev>
References: <135680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135680#issuecomment-905966044
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135680` at d965e512 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages failed to build:

- buildbot-full <https://gist.github.com/6a994dd3c8baf18b63e42f190e5ff785> (python39Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/ef27eddb217ac05ba47fa0523f8b61c9> (python39Packages.buildbot-ui)
- markdown-anki-decks <https://gist.github.com/204e05cb74826671707f4befb2429533>
- python38Packages.buildbot-full <https://gist.github.com/a591286985144272c0617fefb3421d0e>
- python38Packages.buildbot-ui <https://gist.github.com/97a0f8a72e7d54a1350c698c9091bbc2>
- python38Packages.pathy <https://gist.github.com/97950de80221ee38755b9eff3d283f4a>
- python38Packages.scikit-optimize <https://gist.github.com/2e765831c8a0c82014005dd44d4506b7>
- python38Packages.spacy <https://gist.github.com/452df2406e7f6d867fd625675c13e614>
- python38Packages.spacy-transformers <https://gist.github.com/66034645e34160113204ae84a67d1997>
- python38Packages.textacy <https://gist.github.com/88cc65b5303e866ade8dc9c334119e0d>
- python39Packages.optuna <https://gist.github.com/ff5478f7e8ab7623da12a5a60cc728b6>
- python39Packages.pathy <https://gist.github.com/f1a31aeaa36296b495f2caaeabd09de1>
- python39Packages.scikit-optimize <https://gist.github.com/33ffd2b2520b0c3322d384d17b6cc0b1>
- python39Packages.spacy <https://gist.github.com/2c9b0eb15d8e0b5e42f271a7d1575749>
- python39Packages.textacy <https://gist.github.com/a257c44e0b3d6780c34745374ae6f916>

  4 packages skipped due to time constraints:

- python38Packages.optuna
- python39Packages.spacy-transformers
- python39Packages.tensorboardx
- tts

  38 packages built successfully:

- archivy
- buildbot (python39Packages.buildbot)
- passExtensions.pass-import
- pleroma-bot
- python38Packages.buildbot
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.moto
- python38Packages.pyaml
- python38Packages.python-frontmatter
- python38Packages.slack-sdk
- python38Packages.smart-open
- python38Packages.tensorboardx
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.moto
- python39Packages.pyaml
- python39Packages.python-frontmatter
- python39Packages.slack-sdk
- python39Packages.smart-open
- snakemake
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

Near pkgs/development/python-modules/pyaml/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 135680` at d965e512 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- python38Packages.spacy
- python38Packages.spacy-transformers
- python38Packages.textacy
- python39Packages.spacy
- python39Packages.spacy-transformers
- python39Packages.textacy

  7 packages failed to build:

- markdown-anki-decks <https://gist.github.com/491faf4f6f31d42533971cf3af7a0c46>
- python38Packages.optuna <https://gist.github.com/1d0b4d11cdd33f2ca3d55fb46b84b459>
- python38Packages.pathy <https://gist.github.com/f49109816ec5ec5f21edae4deaaa33cf>
- python38Packages.scikit-optimize <https://gist.github.com/7f5f87b6cd67bddc4f936d0d02725753>
- python39Packages.optuna <https://gist.github.com/c308872ba2432cec211af6ece78ba75a>
- python39Packages.pathy <https://gist.github.com/b2ee3f8457f0fbb3f9d18a9c6a95f72c>
- python39Packages.scikit-optimize <https://gist.github.com/96ba96b070f260045ada0494bdd1f65d>

  3 packages skipped due to time constraints:

- python38Packages.tensorboardx
- python39Packages.tensorboardx
- tts

  35 packages built successfully:

- archivy
- passExtensions.pass-import
- pleroma-bot
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.flower
- python38Packages.gensim
- python38Packages.moto
- python38Packages.pyaml
- python38Packages.python-frontmatter
- python38Packages.slack-sdk
- python38Packages.smart-open
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.flower
- python39Packages.gensim
- python39Packages.moto
- python39Packages.pyaml
- python39Packages.python-frontmatter
- python39Packages.slack-sdk
- python39Packages.smart-open
- snakemake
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

Near pkgs/development/python-modules/pyaml/default.nix:31:5:
```
   |
31 |     maintainers = with maintainers; [ ];
   |     ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
