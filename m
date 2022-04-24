From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] devito: init at unstable-2022-04-22
Date: Sun, 24 Apr 2022 22:51:26 +0000
Message-ID: <165484.c1107933538@nixpkgs.nixlore.dev>
In-Reply-To: <165484@nixpkgs.nixlore.dev>
References: <165484@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165484#issuecomment-1107933538
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 165484` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages failed to build and are new build failures:

- python310Packages.devito: plain log <https://termbin.com/8ycj0>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/12731a01e29da7486feb5322c6cf9fbd/raw/index.html>
- python39Packages.devito: plain log <https://termbin.com/ru62>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/8c39630de9a41fd9f2caec498dec1751/raw/index.html>

6 packages built:

- python310Packages.codepy
- python310Packages.contexttimer
- python310Packages.pyrevolve
- python39Packages.codepy
- python39Packages.contexttimer
- python39Packages.pyrevolve

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python310Packages.contexttimer:

A typo in pythonImportsCheck got detected.

python39Packages.contexttimer:

A typo in pythonImportsCheck got detected.
