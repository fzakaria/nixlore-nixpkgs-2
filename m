From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wtype: 2020-09-14 -> 0.3
Date: Thu, 07 Jan 2021 01:51:37 +0000
Message-ID: <108515.c755831768@nixpkgs.nixlore.dev>
In-Reply-To: <108515@nixpkgs.nixlore.dev>
References: <108515@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108515#issuecomment-755831768
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108515` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- rofimoji
- wtype

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rofimoji:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.
