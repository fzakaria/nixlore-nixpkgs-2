From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pybtex-docutils: 0.2.2 -> 1.0.0
Date: Sat, 16 Jan 2021 11:57:24 +0000
Message-ID: <109511.c761551611@nixpkgs.nixlore.dev>
In-Reply-To: <109511@nixpkgs.nixlore.dev>
References: <109511@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109511#issuecomment-761551611
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 109511` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

6 packages built:

- python37Packages.pybtex-docutils
- python37Packages.sphinxcontrib-bibtex
- python38Packages.pybtex-docutils
- python38Packages.sphinxcontrib-bibtex
- python39Packages.pybtex-docutils
- python39Packages.sphinxcontrib-bibtex

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.sphinxcontrib-bibtex:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.sphinxcontrib-bibtex:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.sphinxcontrib-bibtex:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
