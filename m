From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nmigen: update to current git HEAD
Date: Wed, 10 Feb 2021 13:36:34 +0000
Message-ID: <112614.c776710184@nixpkgs.nixlore.dev>
In-Reply-To: <112614@nixpkgs.nixlore.dev>
References: <112614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112614#issuecomment-776710184
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112614` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages failed to build and are new build failures:

- glasgow: log https://termbin.com/13is <https://termbin.com/13is>
- (python38Packages.glasgow): log was empty
- python37Packages.glasgow: log https://termbin.com/6wnr <https://termbin.com/6wnr>
- python39Packages.glasgow: log https://termbin.com/vdlq <https://termbin.com/vdlq>

10 packages built:

- python37Packages.nmigen
- python37Packages.nmigen-boards
- python37Packages.nmigen-soc
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- symbiyosys

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.nmigen-boards:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python38Packages.nmigen-boards:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.

python39Packages.nmigen-boards:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
