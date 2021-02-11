From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jrnl: 1.9.8 -> 2.7
Date: Thu, 11 Feb 2021 00:56:26 +0000
Message-ID: <112684.c777141809@nixpkgs.nixlore.dev>
In-Reply-To: <112684@nixpkgs.nixlore.dev>
References: <112684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112684#issuecomment-777141809
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112684` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

11 packages built:

- av-98
- jrnl
- python37Packages.ansiwrap
- python37Packages.asteval
- python37Packages.papermill
- python38Packages.ansiwrap
- python38Packages.asteval
- python38Packages.papermill
- python39Packages.ansiwrap
- python39Packages.asteval
- python39Packages.papermill

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

av-98:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
