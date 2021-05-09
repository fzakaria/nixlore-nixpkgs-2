From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.watchdog: 2.0.3 -> 2.1.0
Date: Sun, 09 May 2021 21:51:18 +0000
Message-ID: <122392.c835900708@nixpkgs.nixlore.dev>
In-Reply-To: <122392@nixpkgs.nixlore.dev>
References: <122392@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122392#issuecomment-835900708
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122392` at bdc28a01 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  58 packages failed to build:

- aws-sam-cli <https://gist.github.com/ab44d92228ff67f25324a69a82218669>
- coconut <https://gist.github.com/2fed1e18a452fcbb44df4c56fa4f1e02> (python38Packages.coconut)
- datasette <https://gist.github.com/6fa58045339dddaa2a2c9de886b252b5> (python38Packages.datasette)
- devpi-client <https://gist.github.com/200314c3f4a9f4262cc4a9b77f526301>
- devpi-server <https://gist.github.com/f1fcd7d7e9ee900e9af1977f441c1136>
- home-assistant <https://gist.github.com/cb08f125d5b2534767ee4f41834c4784>
- hovercraft <https://gist.github.com/279f27d6c73c8f01eca4ebfb9c9b1ae3>
- maestral <https://gist.github.com/e3cda2b4699f11cbbb5e7b16c10bec6f> (python38Packages.maestral)
- maestral-gui <https://gist.github.com/f71b922ff96500d339d6255ad259be5b>
- markdown-pp <https://gist.github.com/6d52d8ca47dcc89ea8568af91ddf1859>
- octoprint <https://gist.github.com/dbe166f28ba26e3590fb939f1889e295>
- pympress <https://gist.github.com/d39ee4883a18099eb56e682cd272a4fa>
- python38Packages.Nikola <https://gist.github.com/2d3f77f2eb11150813b89e639bd9281f>
- python38Packages.bpython <https://gist.github.com/9180f10fa981887710dabc47729ced6e>
- python38Packages.cornice <https://gist.github.com/af985bb25765ea9b0a3a7b51f190ca29>
- python38Packages.deform <https://gist.github.com/ae83e490319fa35eeedbd8230676ae03>
- python38Packages.easywatch <https://gist.github.com/91229595ff095276b6788a8738beb70f>
- python38Packages.hupper <https://gist.github.com/6df82226532d330b576e2ba64ded071b>
- python38Packages.lektor <https://gist.github.com/16acde1ad0237ea4c59691f8a44bc003>
- python38Packages.ndjson <https://gist.github.com/c6e9af433552a265bc08431f83ca8a01>
- python38Packages.pypugjs <https://gist.github.com/2847c5f49edd365d9cf6c44a54197f05>
- python38Packages.pyramid <https://gist.github.com/b3c579c328f0297e9c9469bb7d26e677>
- python38Packages.pyramid_beaker <https://gist.github.com/a530f787d0e1dbef937c14bfba1728f8>
- python38Packages.pyramid_chameleon <https://gist.github.com/278167558e4491d3706f317b2212e734>
- python38Packages.pyramid_exclog <https://gist.github.com/5f3fd0ea0f90f133f7835c2a06e6a4ee>
- python38Packages.pyramid_hawkauth <https://gist.github.com/fe8aeacd159cdbd1b9b62d4fe51a5282>
- python38Packages.pyramid_jinja2 <https://gist.github.com/35f62b58aed6d77efef4eebe91d6157b>
- python38Packages.pyramid_mako <https://gist.github.com/1648dc65d76957fa84d54941eb748527>
- python38Packages.pyramid_multiauth <https://gist.github.com/a30a228bb878d5c6710a95da85a7de19>
- python38Packages.pytest-watch <https://gist.github.com/0ec8a4f53d705b7aef1c21e49728fe22>
- spyder <https://gist.github.com/859f3dbcd254acab87337a1d4e4b415c> (python38Packages.spyder)
- staticjinja <https://gist.github.com/34c1efc56dcfa557d6e00748bef2a655> (python38Packages.staticjinja)
- python38Packages.watchdog <https://gist.github.com/f977130d9973baa0088367e9eb89e7b7>
- python39Packages.Nikola <https://gist.github.com/88e0aa491ea606d7893595418e3f9741>
- python39Packages.bpython <https://gist.github.com/ec80382ef361454011ab0ae8e616a4f2>
- python39Packages.coconut <https://gist.github.com/410a7148e81d03be5c46e8751c4548ee>
- python39Packages.cornice <https://gist.github.com/ae5b541d908525dc743def932a11d161>
- python39Packages.datasette <https://gist.github.com/9b25d8d2866e8c1d61a28cc7c35170b5>
- python39Packages.deform <https://gist.github.com/17f65bb03f775cb5a1800b3dc86499be>
- python39Packages.easywatch <https://gist.github.com/1fd0fee2015f600a887b5bb0b251289a>
- python39Packages.hupper <https://gist.github.com/2a91fdf601e8b1e7b1196dfcb1b89f96>
- python39Packages.lektor <https://gist.github.com/db03e6160f8e11cf3a1d10cd611e4cd9>
- python39Packages.maestral <https://gist.github.com/a6898c65a4dcc1eb49a42a270815a6d2>
- python39Packages.ndjson <https://gist.github.com/7f6cca1ce962c0d4a8ae70531cbd0148>
- python39Packages.pypugjs <https://gist.github.com/b45efa76db06a6e6c77f3d569125d167>
- python39Packages.pyramid <https://gist.github.com/66fb026b1b5682e9eaef3d7ec5d2b583>
- python39Packages.pyramid_beaker <https://gist.github.com/d3b3f04f4d868fe265807ff896074b15>
- python39Packages.pyramid_chameleon <https://gist.github.com/782cbf3551177b2108fee9a854dec9e9>
- python39Packages.pyramid_exclog <https://gist.github.com/fa13a58a202d6bbb5ed834534dd30434>
- python39Packages.pyramid_hawkauth <https://gist.github.com/398e205305f8ee2afddf0d652edcf1aa>
- python39Packages.pyramid_jinja2 <https://gist.github.com/c685c64742a2f180cb31e5c9628321f2>
- python39Packages.pyramid_mako <https://gist.github.com/21035c02c6ac3ea445a0ba8a3c143ff6>
- python39Packages.pyramid_multiauth <https://gist.github.com/4f2af2a84b0a5d5ed10be2f8e9175274>
- python39Packages.pytest-watch <https://gist.github.com/c7c886ca238c404a187f38fe2d67bc27>
- python39Packages.staticjinja <https://gist.github.com/389bb9cc3047b6eede23595b75f0a288>
- python39Packages.watchdog <https://gist.github.com/b959b468ed8b1bd3f9bd58bb81ae0224>
- streamlit <https://gist.github.com/28c156d8ab4d8f91edd2e4f2fc596f1d>
- topydo <https://gist.github.com/b52a2ca86bf620e37f5bf9eef6773989>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 122392` at bdc28a01 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- home-assistant <https://gist.github.com/7c6449d92f75dfb964db3bf2a0ffd3fa>
- python38Packages.Nikola <https://gist.github.com/f30b3f0d374d635040e4cdeea766af1b>
- python39Packages.Nikola <https://gist.github.com/3d78c191ad3b9324d37a44114e4db3e3>

  61 packages built successfully:

- aws-sam-cli
- buildbot (python38Packages.buildbot)
- buildbot-full (python38Packages.buildbot-full)
- buildbot-ui (python38Packages.buildbot-ui)
- coconut (python38Packages.coconut)
- datasette (python38Packages.datasette)
- devpi-client
- devpi-server
- hovercraft
- maestral (python38Packages.maestral)
- maestral-gui
- markdown-pp
- octoprint
- pympress
- python38Packages.bpython
- python38Packages.cornice
- python38Packages.deform
- python38Packages.easywatch
- python38Packages.hupper
- python38Packages.lektor
- python38Packages.ndjson
- python38Packages.pypugjs
- python38Packages.pyramid
- python38Packages.pyramid_beaker
- python38Packages.pyramid_chameleon
- python38Packages.pyramid_exclog
- python38Packages.pyramid_hawkauth
- python38Packages.pyramid_jinja2
- python38Packages.pyramid_mako
- python38Packages.pyramid_multiauth
- python38Packages.pytest-watch
- spyder (python38Packages.spyder)
- staticjinja (python38Packages.staticjinja)
- python38Packages.watchdog
- python39Packages.bpython
- python39Packages.buildbot
- python39Packages.buildbot-full
- python39Packages.buildbot-ui
- python39Packages.coconut
- python39Packages.cornice
- python39Packages.datasette
- python39Packages.deform
- python39Packages.easywatch
- python39Packages.hupper
- python39Packages.lektor
- python39Packages.maestral
- python39Packages.ndjson
- python39Packages.pypugjs
- python39Packages.pyramid
- python39Packages.pyramid_beaker
- python39Packages.pyramid_chameleon
- python39Packages.pyramid_exclog
- python39Packages.pyramid_hawkauth
- python39Packages.pyramid_jinja2
- python39Packages.pyramid_mako
- python39Packages.pyramid_multiauth
- python39Packages.pytest-watch
- python39Packages.staticjinja
- python39Packages.watchdog
- streamlit
- topydo

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
