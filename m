From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.docker: 4.4.3 -> 4.4.4
Date: Mon, 08 Mar 2021 22:58:40 +0000
Message-ID: <115454.c793148830@nixpkgs.nixlore.dev>
In-Reply-To: <115454@nixpkgs.nixlore.dev>
References: <115454@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115454#issuecomment-793148830
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115454` at 0773b0f1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages marked as broken and skipped:

- mlflow-server
- python38Packages.flower
- python38Packages.mlflow
- python39Packages.flower
- python39Packages.mlflow

  1 package failed to build:

- tts <https://gist.github.com/8a4b01b9eda66d707933dc9ac15d5947>

  33 packages built:

- arion <https://gist.github.com/3dfa210879c401d21ac6225357ca4d59>
- aws-sam-cli <https://gist.github.com/64b596f99cef6549d827b0e199e9fcae>
- buildbot <https://gist.github.com/1816b27131f7862580fe3e7fd640d6ab> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/674a51b4ac9e951afb9073c8082348c2> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/da756f8da6dfd39bc99e61819415264a> (python38Packages.buildbot-ui)
- docker-compose <https://gist.github.com/4ac084813672548adf516d1dbec89987>
- fdroidserver <https://gist.github.com/4e8b8e1f94abb2684665f2b3f4cd5af0>
- python38Packages.celery <https://gist.github.com/0d675fa698844de5dae3013c268e7f69>
- python38Packages.django-raster <https://gist.github.com/7b33224939fbc3a79486c9a6793469d4>
- python38Packages.djmail <https://gist.github.com/17c65e385e146d1c33a8b99eb4b2c421>
- python38Packages.docker <https://gist.github.com/7edd1a87b5144d33b72878442900a488>
- python38Packages.dockerspawner <https://gist.github.com/3b57141fbbeb9cf7d838dd3de9596a89>
- python38Packages.jupyter-repo2docker <https://gist.github.com/9dac04c297a606ef0f016e4f436227e9>
- python38Packages.moto <https://gist.github.com/2c43c55acef2c38d97c6362906c18f7a>
- python38Packages.tensorboardx <https://gist.github.com/13e2552bb6b561029b10726f78d5139e>
- python39Packages.celery <https://gist.github.com/f0cb7be1bc2e80c3bb0d57e7bb99156c>
- python39Packages.django-raster <https://gist.github.com/61b24d5c8ef1dde9c00174ba33d6c988>
- python39Packages.djmail <https://gist.github.com/b0c13f27e61d2a637c4b44662447844c>
- python39Packages.docker <https://gist.github.com/252aea1df0a919e7258d057d62f51721>
- python39Packages.dockerspawner <https://gist.github.com/dd3feaec1374fa3bb347053d4da555ad>
- python39Packages.jupyter-repo2docker <https://gist.github.com/458c9170ea4301355239d44f6ef506fc>
- python39Packages.moto <https://gist.github.com/46c20d0b8bbcdc1664cfbef38691db4e>
- python39Packages.tensorboardx <https://gist.github.com/3a04063da8f82cbf6a4f257696f4b80d>
- sourcehut.buildsrht <https://gist.github.com/c737adff011739f4cf8d48eae6ca0009>
- sourcehut.dispatchsrht <https://gist.github.com/43818744e2e7545494053a9731ae4257>
- sourcehut.gitsrht <https://gist.github.com/9510493e3707d69c4588687cd95055aa>
- sourcehut.hgsrht <https://gist.github.com/031ee73c32a9f5c69e3677171d6aa658>
- sourcehut.hubsrht <https://gist.github.com/ba056c7c61fc34df45149fb7eaa01f0f>
- sourcehut.listssrht <https://gist.github.com/718b562eb2b0c9c4779305ebf2f046c6>
- sourcehut.mansrht <https://gist.github.com/1fceef1bf33153eb4a0ab9c07f73d02e>
- sourcehut.metasrht <https://gist.github.com/4acc88508de067f2a1911ac05860801d>
- sourcehut.pastesrht <https://gist.github.com/e13002974a4a824515e06809ff7153a1>
- sourcehut.todosrht <https://gist.github.com/ad00ec1bb156186c599920cdf3a39f87>

  1 suggestion:

- warning: unused-argument

Unused argument: `pytest`.
Near pkgs/development/python-modules/docker/default.nix:9:3:
```
  |
9 | , pytest
  |   ^
```
