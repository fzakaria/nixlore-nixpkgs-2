From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql: fix building on Apple Silicon
Date: Mon, 12 Apr 2021 14:01:09 +0000
Message-ID: <119133.c817837513@nixpkgs.nixlore.dev>
In-Reply-To: <119133@nixpkgs.nixlore.dev>
References: <119133@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119133#issuecomment-817837513
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 119133` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- powerdns

3 packages built:

- libmysqlconnectorcpp
- mysql57
- mysql80

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libmysqlconnectorcpp:

warning: EvalError
Cannot evaluate attribute ‘libmysqlconnectorcpp’ in ‘/nix/store/2byyqb4d139752xgzf1hfb2wc095g1nd-nixpkgs’.
