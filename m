From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.nmigen, glasgow: update to unstable-2021-02-04
Date: Mon, 08 Feb 2021 16:34:56 +0000
Message-ID: <112210.c775273939@nixpkgs.nixlore.dev>
In-Reply-To: <112210@nixpkgs.nixlore.dev>
References: <112210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112210#issuecomment-775273939
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112210` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build and are new build failures:

- python37Packages.nmigen-soc: log https://termbin.com/t1y6 <https://termbin.com/t1y6>
- python38Packages.nmigen-soc: log https://termbin.com/irj9 <https://termbin.com/irj9>
- python39Packages.nmigen-soc: log https://termbin.com/8ybv <https://termbin.com/8ybv>

9 packages built:

- glasgow (python38Packages.glasgow)
- python37Packages.glasgow
- python37Packages.nmigen
- python37Packages.nmigen-boards
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python39Packages.glasgow
- python39Packages.nmigen
- python39Packages.nmigen-boards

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
