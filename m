From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.graphviz: 0.14.1 -> 0.16
Date: Mon, 18 Jan 2021 21:55:02 +0000
Message-ID: <109507.c762486672@nixpkgs.nixlore.dev>
In-Reply-To: <109507@nixpkgs.nixlore.dev>
References: <109507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109507#issuecomment-762486672
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109507` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

5 packages marked as broken and skipped:

- pepper
- python37Packages.optuna
- python38Packages.optuna
- python39Packages.pyalgotrade
- python39Packages.pyro-ppl

  4 packages failed to build and are new build failures:

- python37Packages.dask-xgboost: log was empty
- python37Packages.xgboost: log was empty
- python38Packages.dask-xgboost: log was empty
- python38Packages.xgboost: log was empty

52 packages built:

- beets
- flexget
- mnemosyne
- python37Packages.WSME
- python37Packages.cherrypy
- python37Packages.graphviz
- python37Packages.heudiconv
- python37Packages.ibis-framework
- python37Packages.mxnet
- python37Packages.nipype
- python37Packages.objgraph
- python37Packages.prov
- python37Packages.pyalgotrade
- python37Packages.pydotplus
- python37Packages.pyro-ppl
- python37Packages.pysonos
- python37Packages.skidl
- python37Packages.soco
- python37Packages.streamz
- python37Packages.ws4py
- python37Packages.xdot
- python37Packages.zerobin
- python38Packages.WSME
- python38Packages.cherrypy
- python38Packages.graphviz
- python38Packages.mxnet
- python38Packages.nipype
- python38Packages.objgraph
- python38Packages.prov
- python38Packages.pyalgotrade
- python38Packages.pydotplus
- python38Packages.pyro-ppl
- python38Packages.pysonos
- python38Packages.skidl
- python38Packages.soco
- python38Packages.streamz
- python38Packages.ws4py
- xdot (python38Packages.xdot)
- python38Packages.zerobin
- python39Packages.cherrypy
- python39Packages.graphviz
- python39Packages.mxnet
- python39Packages.objgraph
- python39Packages.prov
- python39Packages.pydotplus
- python39Packages.skidl
- python39Packages.soco
- python39Packages.ws4py
- python39Packages.xdot
- python39Packages.zerobin
- sabnzbd
- tribler

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.mxnet:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'numpy<=1.15.2,' doesn't match anything in file 'python/setup.py'
substituteStream(): WARNING: pattern 'requests<2.19.0,' doesn't match anything in file 'python/setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.prov:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'six==1.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python37Packages.pydotplus:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.mxnet:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'numpy<=1.15.2,' doesn't match anything in file 'python/setup.py'
substituteStream(): WARNING: pattern 'requests<2.19.0,' doesn't match anything in file 'python/setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.prov:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'six==1.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python38Packages.pydotplus:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.mxnet:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'numpy<=1.15.2,' doesn't match anything in file 'python/setup.py'
substituteStream(): WARNING: pattern 'requests<2.19.0,' doesn't match anything in file 'python/setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.prov:

Please consider this feature to be alpha.

A substituteInPlace with an unused --replace got detected:
```
substituteStream(): WARNING: pattern 'six==1.10.0' doesn't match anything in file 'setup.py'
```
Please check the offending substituteInPlace for typos or changes in source.

python39Packages.pydotplus:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
