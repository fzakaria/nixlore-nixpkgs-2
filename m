From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.html2text: switch to pytestCheckHook
Date: Sat, 06 Feb 2021 19:07:25 +0000
Message-ID: <112103.c774526500@nixpkgs.nixlore.dev>
In-Reply-To: <112103@nixpkgs.nixlore.dev>
References: <112103@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112103#issuecomment-774526500
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112103` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

13 packages built:

- calibre
- fanficfare
- kmymoney
- python37Packages.html2text
- python37Packages.trytond
- python37Packages.weboob
- python38Packages.html2text
- trytond (python38Packages.trytond)
- python38Packages.weboob
- python39Packages.html2text
- python39Packages.trytond
- python39Packages.weboob
- rss2email

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rss2email:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
