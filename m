From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.rstcheck: init at 3.3.1
Date: Tue, 26 Jan 2021 00:29:09 +0000
Message-ID: <110553.c767200300@nixpkgs.nixlore.dev>
In-Reply-To: <110553@nixpkgs.nixlore.dev>
References: <110553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110553#issuecomment-767200300
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110553` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python37Packages.rstcheck: log https://termbin.com/5fcn <https://termbin.com/5fcn>
- python39Packages.rstcheck: log https://termbin.com/8ici <https://termbin.com/8ici>

1 package built:

- python38Packages.rstcheck

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python38Packages.rstcheck:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
