From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fdtools: fix missing gcc -> $CC replacement
Date: Thu, 18 Mar 2021 20:04:07 +0000
Message-ID: <116774.c802250532@nixpkgs.nixlore.dev>
In-Reply-To: <116774@nixpkgs.nixlore.dev>
References: <116774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116774#issuecomment-802250532
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 116774` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- fdtools: plain log <https://termbin.com/f5xk>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/2d18591860f9d65db8d6266f93708bf4/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

fdtools:

warning: EvalError
Cannot evaluate attribute ‘fdtools’ in ‘/nix/store/18hy8vmkz50kmsc7801sd7dzhw00la2i-nixpkgs’.
