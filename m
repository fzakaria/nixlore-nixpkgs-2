From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openbabel: 2.4 -> 3.1.1
Date: Mon, 11 Jan 2021 01:06:24 +0000
Message-ID: <107845.c757578848@nixpkgs.nixlore.dev>
In-Reply-To: <107845@nixpkgs.nixlore.dev>
References: <107845@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107845#issuecomment-757578848
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107845` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- avogadro: log https://termbin.com/uybu <https://termbin.com/uybu>

7 packages built:

- libsForQt5.kalzium (kdeApplications.kalzium ,libsForQt515.kalzium)
- libsForQt512.kalzium
- libsForQt514.kalzium
- openbabel
- python37Packages.openbabel-bindings
- python38Packages.openbabel-bindings
- python39Packages.openbabel-bindings

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.openbabel-bindings:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.openbabel-bindings:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.openbabel-bindings:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
