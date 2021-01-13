From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.faker: 4.18.0 -> 5.5.1
Date: Wed, 13 Jan 2021 17:00:10 +0000
Message-ID: <109269.c759584514@nixpkgs.nixlore.dev>
In-Reply-To: <109269@nixpkgs.nixlore.dev>
References: <109269@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109269#issuecomment-759584514
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109269` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

11 packages marked as broken and skipped:

- gscan2pdf
- mailman-web
- odpdown
- python37Packages.mailman-web
- python37Packages.rl-coach
- python37Packages.toggl-cli
- python38Packages.mailman-web
- python38Packages.rl-coach
- python38Packages.toggl-cli
- python39Packages.mailman-web
- python39Packages.toggl-cli

  13 packages failed to build and are new build failures:

- prospector: log was empty
- python37Packages.django_extensions: log https://termbin.com/6m9h <https://termbin.com/6m9h>
- python37Packages.django_silk: log https://termbin.com/hijb <https://termbin.com/hijb>
- python37Packages.pylint-django: log https://termbin.com/oxd0v <https://termbin.com/oxd0v>
- python37Packages.qiskit: log was empty
- python37Packages.qiskit-aqua: log was empty
- python38Packages.django_extensions: log https://termbin.com/kqvj <https://termbin.com/kqvj>
- python38Packages.django_silk: log https://termbin.com/e0b1 <https://termbin.com/e0b1>
- python38Packages.pylint-django: log https://termbin.com/8jz5z <https://termbin.com/8jz5z>
- python38Packages.qiskit: log was empty
- python38Packages.qiskit-aqua: log was empty
- python39Packages.django_extensions: log https://termbin.com/h1hi <https://termbin.com/h1hi>
- python39Packages.django_silk: log https://termbin.com/6s98 <https://termbin.com/6s98>

72 packages built:

- flexget
- noto-fonts-emoji
- photon
- python37Packages.Quandl (python37Packages.quandl)
- python37Packages.afdko
- python37Packages.booleanoperations
- python37Packages.defcon
- python37Packages.factory_boy
- python37Packages.faker
- python37Packages.flask-restx
- python37Packages.fontmath
- python37Packages.fontparts
- python37Packages.fontpens
- python37Packages.fonttools
- python37Packages.minio
- python37Packages.mutatormath
- python37Packages.nototools
- python37Packages.psautohint
- python37Packages.pytest-factoryboy
- python37Packages.pytest-randomly
- python37Packages.scrapy-fake-useragent
- python37Packages.sslyze
- python37Packages.tld
- python37Packages.ufoprocessor
- python38Packages.Quandl (python38Packages.quandl)
- python38Packages.afdko
- python38Packages.booleanoperations
- python38Packages.defcon
- python38Packages.factory_boy
- python38Packages.faker
- python38Packages.flask-restx
- python38Packages.fontmath
- python38Packages.fontparts
- python38Packages.fontpens
- python38Packages.fonttools
- python38Packages.minio
- python38Packages.mutatormath
- python38Packages.nototools
- python38Packages.psautohint
- python38Packages.pytest-factoryboy
- python38Packages.pytest-randomly
- python38Packages.scrapy-fake-useragent
- sslyze (python38Packages.sslyze)
- python38Packages.tld
- python38Packages.ufoprocessor
- python39Packages.afdko
- python39Packages.booleanoperations
- python39Packages.defcon
- python39Packages.factory_boy
- python39Packages.faker
- python39Packages.flask-restx
- python39Packages.fontmath
- python39Packages.fontparts
- python39Packages.fontpens
- python39Packages.fonttools
- python39Packages.minio
- python39Packages.mutatormath
- python39Packages.nototools
- python39Packages.psautohint
- python39Packages.pytest-factoryboy
- python39Packages.pytest-randomly
- python39Packages.scrapy-fake-useragent
- python39Packages.sslyze
- python39Packages.tld
- python39Packages.ufoprocessor
- rictydiminished-with-firacode
- scfbuild
- sourcehut.gitsrht
- sourcehut.todosrht
- visidata
- xits-math
- xquartz

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.ufoprocessor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.ufoprocessor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.ufoprocessor:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
