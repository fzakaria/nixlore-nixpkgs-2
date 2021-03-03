From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] drone-runner-exec: init at unstable-2020-04-19
Date: Wed, 03 Mar 2021 18:39:29 +0000
Message-ID: <115003.c789965693@nixpkgs.nixlore.dev>
In-Reply-To: <115003@nixpkgs.nixlore.dev>
References: <115003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115003#issuecomment-789965693
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115003` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- drone-runner-exec

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

drone-runner-exec:

warning: unused-argument
Unused argument: `stdenv`.
Near pkgs/development/tools/continuous-integration/drone-runner-exec/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
