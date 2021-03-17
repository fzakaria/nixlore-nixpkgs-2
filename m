From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 3.0.0 -> 3.0.2
Date: Wed, 17 Mar 2021 03:35:14 +0000
Message-ID: <116577.c800767925@nixpkgs.nixlore.dev>
In-Reply-To: <116577@nixpkgs.nixlore.dev>
References: <116577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116577#issuecomment-800767925
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116577` at 67c635ff run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- buildbot <https://gist.github.com/9b945532b8b3bdd0c1a2a4e6b81163c5> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/79a2c4b90cadad56b02994012cdbef24> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/393e548b5d07cfb0bfc7f9e4ab359f85> (python38Packages.buildbot-ui)
- buildbot-worker <https://gist.github.com/f113244a53f1dbc0a6c97a68f09d6df6> (python38Packages.buildbot-worker)
- python38Packages.buildbot-pkg <https://gist.github.com/a8c620d906ca744a623727c76491d803>
- python38Packages.buildbot-plugins.console-view <https://gist.github.com/7b2b706acacc8c4dd35f01fdb336e221>
- python38Packages.buildbot-plugins.grid-view <https://gist.github.com/3d2e5a1c096147d3857d5ba973cccdae>
- python38Packages.buildbot-plugins.waterfall-view <https://gist.github.com/b4c2c745515b853c3d795851e4fd1c65>
- python38Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/df581785859102a7fddd2c78985ff7fd>
- python38Packages.buildbot-plugins.www <https://gist.github.com/05318209f5077e3c83a29e36e6a58a15>
- python39Packages.buildbot <https://gist.github.com/34fecd498126bebe868023b05bda6727>
- python39Packages.buildbot-full <https://gist.github.com/0c3ab7692c13f4a4a08583dd755bf203>
- python39Packages.buildbot-pkg <https://gist.github.com/1963f53f517e5a47a3a8616f1e55ff89>
- python39Packages.buildbot-plugins.console-view <https://gist.github.com/7b7dad67d85df7c7005ccfa1b203f4d1>
- python39Packages.buildbot-plugins.grid-view <https://gist.github.com/6861bd3f1b0f19e05abaf8f3d10f4760>
- python39Packages.buildbot-plugins.waterfall-view <https://gist.github.com/1413dac57a5824c0db7737b892352a5b>
- python39Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/977a9b23972fef5439fbe3cd266017fd>
- python39Packages.buildbot-plugins.www <https://gist.github.com/414e6e3e3c9c351805fdbcf71e659f3a>
- python39Packages.buildbot-ui <https://gist.github.com/1953f988d60852a3ca05e579d5fd7b6a>
- python39Packages.buildbot-worker <https://gist.github.com/7e691138f360a5e5b2d2c65eaffccda6>

  7 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/pkg.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:115:7:
```
    |
115 |       license = licenses.gpl2;
    |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:27:7:
```
   |
27 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:49:7:
```
   |
49 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:71:7:
```
   |
71 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:93:7:
```
   |
93 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/worker.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 116577` at 67c635ff run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built successfully:

- buildbot <https://gist.github.com/e5242fddc3a312e536e1a5b03ab7437a> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/380afc1fb60664f2d679147ae14e2d64> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/747668d170f2d5cad29996a44bf731f0> (python38Packages.buildbot-ui)
- buildbot-worker <https://gist.github.com/2635bb1fb9dfa95aa4b444d799557ffb> (python38Packages.buildbot-worker)
- python38Packages.buildbot-pkg <https://gist.github.com/beb51246401e1a33163073316b38c557>
- python38Packages.buildbot-plugins.console-view <https://gist.github.com/f93c9eda3e3e564dd098b76e62175c15>
- python38Packages.buildbot-plugins.grid-view <https://gist.github.com/cb83f52630c0d567bfa11fc6602992c0>
- python38Packages.buildbot-plugins.waterfall-view <https://gist.github.com/53cee6dc5877cb6291511de65b1cac8f>
- python38Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/d134f18369b4a32554fe18fd5c13eba1>
- python38Packages.buildbot-plugins.www <https://gist.github.com/1bbf49e4bb33260062560828508acf42>
- python39Packages.buildbot-pkg <https://gist.github.com/ac22c76b76e25ae9c299bc97292be9a3>
- python39Packages.buildbot-plugins.console-view <https://gist.github.com/57c0926ae34e19ed3ebc5dcd0ed41687>
- python39Packages.buildbot-plugins.grid-view <https://gist.github.com/db6cecc5e018e81a95b7f1012b1ea20f>
- python39Packages.buildbot-plugins.waterfall-view <https://gist.github.com/02155d56d620e3a87bbea735e6b983fc>
- python39Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/bfa8d1453c980c5a9399f5aa0651f146>
- python39Packages.buildbot-plugins.www <https://gist.github.com/d1a55fa3f57623dfae6ed8c29c55e9fa>
- python39Packages.buildbot-worker <https://gist.github.com/1fe5577b43ef463ab5a9115dbcf81902>

  7 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/pkg.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:115:7:
```
    |
115 |       license = licenses.gpl2;
    |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:27:7:
```
   |
27 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:49:7:
```
   |
49 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:71:7:
```
   |
71 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/plugins.nix:93:7:
```
   |
93 |       license = licenses.gpl2;
   |       ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/python-modules/buildbot/worker.nix:26:5:
```
   |
26 |     license = licenses.gpl2;
   |     ^
```
