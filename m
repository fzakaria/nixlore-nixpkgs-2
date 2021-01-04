From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libusb1: 1.9 -> 1.9.1
Date: Mon, 04 Jan 2021 01:44:35 +0000
Message-ID: <108292.c753716401@nixpkgs.nixlore.dev>
In-Reply-To: <108292@nixpkgs.nixlore.dev>
References: <108292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108292#issuecomment-753716401
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108292` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  8 packages failed to build and are new build failures:

- glasgow: log was empty
- (python38Packages.glasgow): log was empty
- hwi: log https://hastebin.com/raw/etakonexej <https://hastebin.com/raw/etakonexej>
- (python38Packages.hwi): log https://hastebin.com/raw/etakonexej <https://hastebin.com/raw/etakonexej>
- python37Packages.glasgow: log https://hastebin.com/raw/etakonexej <https://hastebin.com/raw/etakonexej>
- python37Packages.hwi: log https://hastebin.com/raw/dacafidono <https://hastebin.com/raw/dacafidono>
- python39Packages.glasgow: log https://hastebin.com/raw/dacafidono <https://hastebin.com/raw/dacafidono>
- python39Packages.hwi: log https://hastebin.com/raw/monanodife <https://hastebin.com/raw/monanodife>

32 packages built:

- electrum
- keepkey_agent (python38Packages.keepkey_agent)
- libfx2 (python38Packages.fx2)
- nrfutil
- python37Packages.adb-homeassistant
- python37Packages.adb-shell
- python37Packages.androidtv
- python37Packages.firetv
- python37Packages.fx2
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
- python39Packages.keepkey
- python39Packages.keepkey_agent
- python39Packages.libusb1
- python39Packages.trezor
- python39Packages.trezor_agent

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

python39Packages.keepkey_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.trezor_agent:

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

python39Packages.keepkey_agent:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.trezor_agent:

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
