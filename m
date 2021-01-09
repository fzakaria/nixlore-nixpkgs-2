From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gpgme: fix build on darwin
Date: Sat, 09 Jan 2021 22:12:13 +0000
Message-ID: <108752.c757374951@nixpkgs.nixlore.dev>
In-Reply-To: <108752@nixpkgs.nixlore.dev>
References: <108752@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108752#issuecomment-757374951
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108752` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

23 packages marked as broken and skipped:

- almanah
- atom
- atom-beta
- falkon
- gmic-qt-krita
- gnome-recipes
- gnome3.nautilus-python
- krunner-pass
- latte-dock
- libsForQt5.alkimia
- libsForQt512.alkimia
- libsForQt514.alkimia
- libsForQt515.alkimia
- maia-icon-theme
- mail-notification
- malcontent-ui
- mate.mate-utils
- odpdown
- profanity
- quassel
- quasselClient
- udiskie
- virt-manager-qt

  5 packages failed to build and are new build failures:

- balsa: log was empty
- dar: log was empty
- libcryptui: log https://termbin.com/y43z <https://termbin.com/y43z>
- libdnf: log was empty
- microdnf: log was empty

43 packages built:

- aerc
- afew
- dino
- gmime3
- gpa
- gpgme
- gpgstats
- grepm
- haskellPackages.bindings-gpgme
- haskellPackages.notmuch
- libjcat
- librepo
- libsForQt5.qgpgme (libsForQt512.qgpgme)
- libsForQt514.qgpgme
- libsForQt515.qgpgme
- lieer
- mu
- muchsync
- mutt (mutt-with-sidebar)
- nasty
- neomutt
- nix-prefetch-docker
- notmuch
- notmuch-addrlookup
- phrasendrescher
- python37Packages.gpgme
- python37Packages.librepo
- python37Packages.notmuch
- python37Packages.notmuch2
- python37Packages.pygpgme
- python38Packages.gpgme
- python38Packages.librepo
- python38Packages.notmuch
- python38Packages.notmuch2
- python38Packages.pygpgme
- python39Packages.gpgme
- python39Packages.librepo
- python39Packages.notmuch
- python39Packages.notmuch2
- python39Packages.pygpgme
- ripasso-cursive
- skopeo
- sylpheed

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

lieer:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.notmuch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.notmuch2:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.notmuch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.notmuch2:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.notmuch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.notmuch2:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
