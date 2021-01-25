From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rofi: wrap gdk-pixbuf, fixes svg icons
Date: Mon, 25 Jan 2021 20:45:14 +0000
Message-ID: <110805.c767101537@nixpkgs.nixlore.dev>
In-Reply-To: <110805@nixpkgs.nixlore.dev>
References: <110805@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110805#issuecomment-767101537
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 110805` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

7 packages built:

- i3-layout-manager
- rofi
- rofi-file-browser
- rofi-menugen
- rofi-pass
- rofi-systemd
- rofimoji

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

rofimoji:

Zero tests run by pytest got detected: 'Ran 0 tests in 0.000s'
You have the following options to fix this:
  - Tell pytest(CheckHook) where to find the tests included in the package
  - Check if the GitHub Repo contains tests but they are not shipped with Pypi. If so please switch to `fetchFromGitHub`.
  - If the Packages does not contain any tests add `'doCheck = false;'` and a `pythonImportsCheck`.
