From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] liblapack: 3.9.0 -> 3.9.1-pre
Date: Fri, 19 Mar 2021 00:00:47 +0000
Message-ID: <116796.c802399705@nixpkgs.nixlore.dev>
In-Reply-To: <116796@nixpkgs.nixlore.dev>
References: <116796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116796#issuecomment-802399705
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116796` at cc15284d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  410 packages marked as broken and skipped:

- awsebcli
- bareos
- bonfire
- cassandra_2_1
- cassandra_2_2
- dmd
- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize
- ...

  3997 packages skipped due to time constraints:

- Literate
- R
- abcl
- abiword
- acme-client
- actdiag (python38Packages.actdiag)
- adapta-gtk-theme
- adoptopenjdk-icedtea-web
- aiodnsbrute
- alloy (alloy5)
- ...

  34 packages built successfully:

- clean <https://gist.github.com/420d30a6d1dd3830d8fd5d49ecdc3a0c>
- cwebbin <https://gist.github.com/7554d93cfbe1ff2c99c8bd2226affc53>
- dialog <https://gist.github.com/70067b79157a73e82a0f893389a90c5b>
- dnsperf <https://gist.github.com/e0c88182901ff06217a8d6dc2f990f77>
- dxa <https://gist.github.com/d8212f5ceb562440f687dba30d4540d5>
- lowdown <https://gist.github.com/a3f4bc07f92fa6ff2ee4d288bc40cc83>
- m2r <https://gist.github.com/66b4097ce7a637316360bdc3427ab027>
- oh-my-zsh <https://gist.github.com/e74e538278f92ee9fc5011df22169ae8>
- python38Packages.buildbot-pkg <https://gist.github.com/eb1db96f493e805895aef564fa56021a>
- python38Packages.buildbot-plugins.console-view <https://gist.github.com/02625a0811ff44b6d3e4fb3fcc8a3130>
- python38Packages.buildbot-plugins.grid-view <https://gist.github.com/1d70275132fed0cdf5a2a3c07bdf6e0d>
- python38Packages.buildbot-plugins.waterfall-view <https://gist.github.com/12e07eefd166f2a0c8724fb63ffe6c47>
- python38Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/fde40b5dd28bf5960399bd53a5efcf2e>
- python38Packages.buildbot-plugins.www <https://gist.github.com/46fadf317f29164d117f42177467ed1e>
- python38Packages.deprecated <https://gist.github.com/0404ffcf5fefba98271a099e9121216a>
- python38Packages.ftputil <https://gist.github.com/565483c80193630841c91e7f9c0f690e>
- python38Packages.geventhttpclient <https://gist.github.com/9c0620e16cf1c33a394f51790e511904>
- python38Packages.ijson <https://gist.github.com/c89daa5ae18709f8639a903ee791d91c>
- python38Packages.inflect <https://gist.github.com/2472ae6793e134db8d9b8043e2ccd118>
- python39Packages.buildbot-pkg <https://gist.github.com/5911e3e43920d45c26a01c4fbdcdaf7b>
- python39Packages.buildbot-plugins.console-view <https://gist.github.com/8cab93ac390e6a62de1eaf379631041f>
- python39Packages.buildbot-plugins.grid-view <https://gist.github.com/51c385f4be17f90bcfe14c989cc7fd20>
- python39Packages.buildbot-plugins.waterfall-view <https://gist.github.com/eaa15d621b4f63238705a2887e69c664>
- python39Packages.buildbot-plugins.wsgi-dashboards <https://gist.github.com/e2f0b680ce10a3a376dd82ea4a64e7e5>
- python39Packages.buildbot-plugins.www <https://gist.github.com/4507601cd6539e72c81b046503ee914e>
- python39Packages.ijson <https://gist.github.com/aa4ff376fa1f487fcb3c8ec98e393595>
- python39Packages.yapf <https://gist.github.com/549df236c247796828e099bc7ec65c13>
- rdkafka <https://gist.github.com/07c36de98dee4506a15ff2ad7ccbfd4d>
- spdx-license-list-data <https://gist.github.com/6f3c74bba33716a1535e84f8d363870a>
- vimPlugins.deoplete-khard <https://gist.github.com/db94164370923c425d333a19e5b624e4>
- vimPlugins.deoplete-nvim <https://gist.github.com/ae755447f7146dd480ab6d6071f96745>
- vimPlugins.vimsence <https://gist.github.com/e9e3e193e2bbdd2ce6d1c876a8d1e8b0>
- xa <https://gist.github.com/783f0a06da693da7ccf992e88938206d>
- yapf <https://gist.github.com/dfd89adf5a95e8304d04c23ab3e59ce1>

  11 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/ftputil/default.nix:27:3:
```
   |
27 |   meta = with lib; {
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/inflect/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/development/tools/misc/cwebbin/default.nix:41:3:
```
   |
41 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/misc/cwebbin/default.nix:47:3:
```
   |
47 |   installPhase = ''
   |   ^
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
- warning: unused-argument

Unused argument: `tox`.
Near pkgs/development/python-modules/deprecated/default.nix:2:18:
```
  |
2 |   wrapt, pytest, tox }:
  |                  ^
```
