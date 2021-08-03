From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] qtkeychain: 0.9.1 -> 0.12.0
Date: Tue, 03 Aug 2021 05:49:01 +0000
Message-ID: <132457.c891550292@nixpkgs.nixlore.dev>
In-Reply-To: <132457@nixpkgs.nixlore.dev>
References: <132457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132457#issuecomment-891550292
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132457` at 2f890d14 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- libsForQt514.akonadi-calendar <https://gist.github.com/1ed405a8c81043645021eb88729465ac>
- libsForQt514.calendarsupport <https://gist.github.com/527571c82002581839119230ebac671c>
- libsForQt514.eventviews <https://gist.github.com/432ae270f6554cd0eda4d4238f78a58a>
- libsForQt514.incidenceeditor <https://gist.github.com/6288514466be2de526a448d192f9f200>
- libsForQt514.kmailtransport <https://gist.github.com/405552bcc928457aacdf19bbee3b0efb>
- libsForQt514.libgravatar <https://gist.github.com/3a4b38a4143a5e7fb766caab580dafa0>
- libsForQt514.libkdepim <https://gist.github.com/10bf38218a44c5b12fdc0a475704604a>
- libsForQt514.mailimporter <https://gist.github.com/702342e728c838eb4fa42248a0dd58da>
- libsForQt514.pimcommon <https://gist.github.com/b06ccd3693442b64095f4b1f1ff3ebae>

  85 packages skipped due to time constraints:

- calligra
- drawpile
- kstars
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadiconsole (libsForQt515.akonadiconsole ,plasma5Packages.akonadiconsole)
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.kaddressbook (libsForQt515.kaddressbook ,plasma5Packages.kaddressbook)
- libsForQt5.kalarm (libsForQt515.kalarm ,plasma5Packages.kalarm)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- ...

  15 packages built successfully:

- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kldap (libsForQt515.kldap ,plasma5Packages.kldap)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- libsForQt5.qtkeychain (libsForQt515.qtkeychain ,plasma5Packages.qtkeychain)
- libsForQt512.qtkeychain
- libsForQt514.kldap
- libsForQt514.qtkeychain
- restique

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/qtkeychain/default.nix:36:3:
```
   |
36 |   meta = {
   |   ^
```
- warning: name-and-version <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/name-and-version.md>

Did you mean to pass `pname` instead of `name` to `mkDerivation`?

Near pkgs/development/libraries/qtkeychain/default.nix:9:3:
```
  |
9 |   name = "qtkeychain-${version}";
  |   ^
```
Near pkgs/development/libraries/qtkeychain/default.nix:10:3:
```
   |
10 |   version = "0.12.0";            # verify after nix-build with `grep -R "set(PACKAGE_VERSION " result/`
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.

--------

Result of `nixpkgs-review pr 132457` at 2f890d14 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages failed to build:

- libsForQt514.akonadi-calendar <https://gist.github.com/fee1afecec8e5ca42e51af847db2714d>
- libsForQt514.calendarsupport <https://gist.github.com/e3353d1e84523e75f5d790bd1364b494>
- libsForQt514.eventviews <https://gist.github.com/da1075ee54a13c2f6329f20677b6511e>
- libsForQt514.incidenceeditor <https://gist.github.com/5af0bcf4a584719186025d114fae4906>
- libsForQt514.kmailtransport <https://gist.github.com/782b93f1ae23413642cb6c9244ccb0fc>
- libsForQt514.libgravatar <https://gist.github.com/d8d95159caceb0bb8f8eeff26ec81121>
- libsForQt514.libkdepim <https://gist.github.com/e890071206779f13507e76a8db08d274>
- libsForQt514.mailimporter <https://gist.github.com/d51efab647187ce3f6edb5dca5273c79>
- libsForQt514.pimcommon <https://gist.github.com/5bc5faa61e76fa16ff5646b22dce5b02>

  85 packages skipped due to time constraints:

- calligra
- drawpile
- kstars
- libsForQt5.akonadi-calendar-tools (libsForQt515.akonadi-calendar-tools ,plasma5Packages.akonadi-calendar-tools)
- libsForQt5.akonadi-import-wizard (libsForQt515.akonadi-import-wizard ,plasma5Packages.akonadi-import-wizard)
- libsForQt5.akonadiconsole (libsForQt515.akonadiconsole ,plasma5Packages.akonadiconsole)
- libsForQt5.akregator (libsForQt515.akregator ,plasma5Packages.akregator)
- libsForQt5.kaddressbook (libsForQt515.kaddressbook ,plasma5Packages.kaddressbook)
- libsForQt5.kalarm (libsForQt515.kalarm ,plasma5Packages.kalarm)
- libsForQt5.kdepim-addons (libsForQt515.kdepim-addons ,plasma5Packages.kdepim-addons)
- ...

  14 packages built successfully:

- libsForQt5.akonadi-calendar (libsForQt515.akonadi-calendar ,plasma5Packages.akonadi-calendar)
- libsForQt5.calendarsupport (libsForQt515.calendarsupport ,plasma5Packages.calendarsupport)
- libsForQt5.eventviews (libsForQt515.eventviews ,plasma5Packages.eventviews)
- libsForQt5.incidenceeditor (libsForQt515.incidenceeditor ,plasma5Packages.incidenceeditor)
- libsForQt5.kldap (libsForQt515.kldap ,plasma5Packages.kldap)
- libsForQt5.kmailtransport (libsForQt515.kmailtransport ,plasma5Packages.kmailtransport)
- libsForQt5.libgravatar (libsForQt515.libgravatar ,plasma5Packages.libgravatar)
- libsForQt5.libkdepim (libsForQt515.libkdepim ,plasma5Packages.libkdepim)
- libsForQt5.mailimporter (libsForQt515.mailimporter ,plasma5Packages.mailimporter)
- libsForQt5.pimcommon (libsForQt515.pimcommon ,plasma5Packages.pimcommon)
- libsForQt5.qtkeychain (libsForQt515.qtkeychain ,plasma5Packages.qtkeychain)
- libsForQt512.qtkeychain
- libsForQt514.kldap
- libsForQt514.qtkeychain

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
