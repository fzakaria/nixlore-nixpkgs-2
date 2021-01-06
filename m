From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.pyppeteer: 0.2.2 -> 0.2.4
Date: Wed, 06 Jan 2021 12:53:43 +0000
Message-ID: <108556.c755282714@nixpkgs.nixlore.dev>
In-Reply-To: <108556@nixpkgs.nixlore.dev>
References: <108556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108556#issuecomment-755282714
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108556` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- python37Packages.pyppeteer
- python38Packages.pyppeteer
- python39Packages.pyppeteer
- urlwatch

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

urlwatch:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
