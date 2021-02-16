From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] secretscanner: init at 20210214-42a38f9
Date: Tue, 16 Feb 2021 04:15:40 +0000
Message-ID: <113145.c779569617@nixpkgs.nixlore.dev>
In-Reply-To: <113145@nixpkgs.nixlore.dev>
References: <113145@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113145#issuecomment-779569617
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 113145` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- secretscanner

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

secretscanner:

Unused argument: `docker`.
Near pkgs/tools/security/secretscanner/default.nix:3:3:
```
  |
3 | , docker
  |   ^
```
