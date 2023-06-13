From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] qtkeychain: 0.12.0 -> 0.14.1
Date: Tue, 13 Jun 2023 13:46:38 +0000
Message-ID: <237566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237566
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Changes: https://github.com/frankosterfeld/qtkeychain/blob/0.14.1/ChangeLog

I had trouble building a qt6 package with qtkeychain, and it seems upstream has had some cmake-related fixes in the meantime that made it work.

###### Things done
- Built on platform(s)
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] x86_64-darwin
  - [ ] aarch64-darwin
- [ ] For non-Linux: Is `sandbox = true` set in `nix.conf`? (See [Nix manual](https://nixos.org/manual/nix/stable/command-ref/conf-file.html))
- [ ] Tested, as applicable:
  - [NixOS test(s)](https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests) (look inside [nixos/tests](https://github.com/NixOS/nixpkgs/blob/master/nixos/tests))
  - and/or [package tests](https://nixos.org/manual/nixpkgs/unstable/#sec-package-tests)
  - or, for functions and "core" functionality, tests in [lib/tests](https://github.com/NixOS/nixpkgs/blob/master/lib/tests) or [pkgs/test](https://github.com/NixOS/nixpkgs/blob/master/pkgs/test)
  - made sure NixOS tests are [linked](https://nixos.org/manual/nixpkgs/unstable/#ssec-nixos-tests-linking) to the relevant packages
- [x] Tested compilation of all packages that depend on this change using `nix-shell -p nixpkgs-review --run "nixpkgs-review rev HEAD"`. Note: all changes have to be committed, also see [nixpkgs-review usage](https://github.com/Mic92/nixpkgs-review#usage)
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [23.11 Release Notes (or backporting 23.05 Release notes)](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#generating-2305-release-notes)
  - [ ] (Package updates) Added a release notes entry if the change is major or breaking
  - [ ] (Module updates) Added a release notes entry if the change is significant
  - [ ] (Module addition) Added a release notes entry if adding a new NixOS module
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

----

Result of `nixpkgs-review` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- qgis-ltr

  69 packages built:

- drawpile
- globalprotect-openconnect
- kstars
- ktextaddons
- libquotient
- libsForQt5.akonadi-calendar
- libsForQt5.akonadi-calendar-tools
- libsForQt5.akonadi-calendar-tools.dev
- libsForQt5.akonadi-calendar.dev
- libsForQt5.akonadi-import-wizard
- libsForQt5.akonadi-import-wizard.dev
- libsForQt5.akonadiconsole
- libsForQt5.akregator
- libsForQt5.akregator.dev
- libsForQt5.calendarsupport
- libsForQt5.calendarsupport.dev
- libsForQt5.eventviews
- libsForQt5.eventviews.dev
- libsForQt5.incidenceeditor
- libsForQt5.incidenceeditor.dev
- libsForQt5.kaddressbook
- libsForQt5.kalarm
- libsForQt5.kalendar
- libsForQt5.kasts
- libsForQt5.kdepim-addons
- libsForQt5.kdepim-runtime
- libsForQt5.kio-gdrive
- libsForQt5.kldap
- libsForQt5.kldap.dev
- libsForQt5.kmail
- libsForQt5.kmail-account-wizard
- libsForQt5.kmail.doc
- libsForQt5.kmailtransport
- libsForQt5.kmailtransport.dev
- libsForQt5.knotes
- libsForQt5.kontact
- libsForQt5.korganizer
- libsForQt5.libgravatar
- libsForQt5.libgravatar.dev
- libsForQt5.libkdepim
- libsForQt5.libksieve
- libsForQt5.libksieve.dev
- libsForQt5.mailcommon
- libsForQt5.mailcommon.dev
- libsForQt5.mailimporter
- libsForQt5.mauikit-calendar
- libsForQt5.mbox-importer
- libsForQt5.messagelib
- libsForQt5.messagelib.dev
- libsForQt5.neochat
- libsForQt5.pim-data-exporter
- libsForQt5.pim-sieve-editor
- libsForQt5.pimcommon
- libsForQt5.pimcommon.dev
- libsForQt5.qtkeychain
- libsForQt5.tokodon
- libsForQt5.zanshin
- maui-shell
- mirage-im
- mixxx
- mudlet
- nextcloud-client
- nextcloud-client.dev
- nheko
- owncloud-client
- qgis
- qt6Packages.qtkeychain
- quaternion
- restique

---
GitHub: https://github.com/NixOS/nixpkgs/pull/237566
base-commit: 6dfc82118fa0424e15e8e9ace1710c814b642d16
