From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python-modules.weasyprint: 50 -> 52
Date: Mon, 04 Jan 2021 02:56:02 +0000
Message-ID: <107976.c753731182@nixpkgs.nixlore.dev>
In-Reply-To: <107976@nixpkgs.nixlore.dev>
References: <107976@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107976#issuecomment-753731182
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 107976` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- python39Packages.xml2rfc

  1 package failed to build and are new build failure:

- python39Packages.weasyprint: log was empty

5 packages built:

- python37Packages.weasyprint
- python37Packages.xml2rfc
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- sourcehut.metasrht

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sourcehut.metasrht:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add \'doCheck = false;'` and a `pythonImportsCheck`.

Python 3.9 build failure is unrelated.
