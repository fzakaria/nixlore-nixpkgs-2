From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libusb1: 1.9 -> 1.9.1
Date: Mon, 04 Jan 2021 02:22:36 +0000
Message-ID: <108292.c753723717@nixpkgs.nixlore.dev>
In-Reply-To: <108292@nixpkgs.nixlore.dev>
References: <108292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108292#issuecomment-753723717
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108292` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- hwi: log https://hastebin.com/raw/kohinasune <https://hastebin.com/raw/kohinasune>
- (python38Packages.hwi): log https://hastebin.com/raw/kohinasune <https://hastebin.com/raw/kohinasune>
- python37Packages.hwi: log https://hastebin.com/raw/jusiseleru <https://hastebin.com/raw/jusiseleru>
- python39Packages.hwi: log https://hastebin.com/raw/kebegufuza <https://hastebin.com/raw/kebegufuza>

36 packages built:

- electron-cash
- electrum
- electrum-ltc
- glasgow (python38Packages.glasgow)
- keepkey_agent (python38Packages.keepkey_agent)
- libfx2 (python38Packages.fx2)
- nrfutil
- python37Packages.adb-homeassistant
- python37Packages.adb-shell
- python37Packages.androidtv
- python37Packages.firetv
- python37Packages.fx2
- python37Packages.glasgow
- python37Packages.keepkey
- python37Packages.keepkey_agent
- python37Packages.libusb1
- python37Packages.trezor
- python37Packages.trezor_agent
- python38Packages.adb-homeassistant
- python38Packages.adb-shell
- python38Packages.androidtv
- python38Packages.firetv
- python38Packages.keepkey
- python38Packages.libusb1
- python38Packages.trezor
- trezor_agent (python38Packages.trezor_agent)
- python39Packages.adb-homeassistant
- python39Packages.adb-shell
- python39Packages.androidtv
- python39Packages.firetv
- python39Packages.fx2
- python39Packages.glasgow
- python39Packages.keepkey
- python39Packages.libusb1
- python39Packages.trezor
- steamcontroller

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

keepkey_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.keepkey_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python37Packages.trezor_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

steamcontroller:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

trezor_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
