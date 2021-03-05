From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] re2c: fix CVE-2018-21232
Date: Fri, 05 Mar 2021 23:26:30 +0000
Message-ID: <114391.c791786378@nixpkgs.nixlore.dev>
In-Reply-To: <114391@nixpkgs.nixlore.dev>
References: <114391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114391#issuecomment-791786378
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114391` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and are new build failure:

- home-assistant: log was empty

1 package built:

- git

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

git:

warning: EvalError
Cannot evaluate attribute ‘git’ in ‘/nix/store/ylhg3ahg2dw04b8ay5lrl7skc5f39a5q-nixpkgs’.
