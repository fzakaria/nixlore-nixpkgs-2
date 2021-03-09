From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildbot: 2.10.1 -> 3.0.0
Date: Tue, 09 Mar 2021 01:27:11 +0000
Message-ID: <115467.c793241453@nixpkgs.nixlore.dev>
In-Reply-To: <115467@nixpkgs.nixlore.dev>
References: <115467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115467#issuecomment-793241453
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115467` at 7922fbc1 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built:

- buildbot <https://gist.github.com/2a1f4530a0bad8fd8f98f158185302e5> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/8eacd823ace43d66687970612eee073c> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/cb790cb48f6681ac747636443ca21bc2> (python38Packages.buildbot-ui)
- buildbot-worker <https://gist.github.com/e6ae04068f18103b608e89972780ac41> (python38Packages.buildbot-worker)
- python38Packages.buildbot-pkg <https://gist.github.com/4bcfd8668c882cfc2bec967620f39ac9>
- python38Packages.buildbot-plugins.console-view <https://gist.github.com/f1e543ca0235be3c31e91dd48e6cf936>
- python38Packages.buildbot-plugins.grid-view <https://gist.github.com/3ba9861f90c74a2d75d1d6b6203c6503>
- python38Packages.buildbot-plugins.waterfall-view <https://gist.github.com/504694de651c6b2062d48dfc3bba7ed1>
- python38Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/31c6c030b6b3185aa89fb4b6a25d5e3e>
- python38Packages.buildbot-plugins.www <https://gist.github.com/3bf773ebe611a19a59709841b9f4cda3>
- python39Packages.buildbot <https://gist.github.com/3818d95b8464203b8c85cd3cad5b049b>
- python39Packages.buildbot-full <https://gist.github.com/8d1dd335c4c9dd7deaff47a2767f4459>
- python39Packages.buildbot-pkg <https://gist.github.com/01492e6d4c3b55f80737ad1994aa78bb>
- python39Packages.buildbot-plugins.console-view <https://gist.github.com/9ba32a6d7de56b54fdb95c371893c4f4>
- python39Packages.buildbot-plugins.grid-view <https://gist.github.com/a9c538a24d0fb8e35afc0541947a6656>
- python39Packages.buildbot-plugins.waterfall-view <https://gist.github.com/1e7145508ba0844abbc796fb4c0e3867>
- python39Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/194de12a155cfb687885302cf9e87472>
- python39Packages.buildbot-plugins.www <https://gist.github.com/5b247cdd1141de38a020d2d7a6f640bc>
- python39Packages.buildbot-ui <https://gist.github.com/37653f5edc2424fd6646ae592c914cda>
- python39Packages.buildbot-worker <https://gist.github.com/38ab1062fe8fe94bedf15e9d03728be9>

  9 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/development/python-modules/buildbot/default.nix:15:5:
```
   |
15 |     installPhase = ''
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/buildbot/default.nix:15:5:
```
   |
15 |     installPhase = ''
   |     ^
```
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

Result of `nixpkgs-review pr 115467` at 7922fbc1 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  17 packages built:

- buildbot <https://gist.github.com/edd9e815c03407a3ca894a3e7826e81d> (python38Packages.buildbot)
- buildbot-full <https://gist.github.com/285d7f64dec2bb83b727a9fcbbe864bc> (python38Packages.buildbot-full)
- buildbot-ui <https://gist.github.com/490df6d6678a0a96487fdd1fc7b1d808> (python38Packages.buildbot-ui)
- buildbot-worker <https://gist.github.com/cc8b3b2940150c1717df5f8019ee7af8> (python38Packages.buildbot-worker)
- python38Packages.buildbot-pkg <https://gist.github.com/971317d6de49e26f9f2952f6e93c92bd>
- python38Packages.buildbot-plugins.console-view <https://gist.github.com/721b515778721a00f2f862885b0e3d51>
- python38Packages.buildbot-plugins.grid-view <https://gist.github.com/5b169cec5541dbad7b10f8ddf1ccffb4>
- python38Packages.buildbot-plugins.waterfall-view <https://gist.github.com/42f74bbcd6c27dc5261105ed6e662b73>
- python38Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/1840b5eae9faa4e5e1d87bb4bb2bcabb>
- python38Packages.buildbot-plugins.www <https://gist.github.com/5b2dca2c336194d613741c1910ccdff1>
- python39Packages.buildbot-pkg <https://gist.github.com/83f4f3b7cfca2162f6962decb54f40b7>
- python39Packages.buildbot-plugins.console-view <https://gist.github.com/c3529d688bc78a9ac520ba5accb11e18>
- python39Packages.buildbot-plugins.grid-view <https://gist.github.com/d76139a80b97de3be033034b183aed06>
- python39Packages.buildbot-plugins.waterfall-view <https://gist.github.com/cc89071bb28d0855e5449ebd28745f49>
- python39Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/6390e988dbd7326a000a3ea3e4a09bdf>
- python39Packages.buildbot-plugins.www <https://gist.github.com/32adf4ea5129b22d0d48ec9e697fcdec>
- python39Packages.buildbot-worker <https://gist.github.com/e95b9f9d4045a99dd3bb1e8aa0ea2d15>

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
