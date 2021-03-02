From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wine{Unstable,Staging}: 6.2 -> 6.3
Date: Tue, 02 Mar 2021 12:49:20 +0000
Message-ID: <114645.c788884680@nixpkgs.nixlore.dev>
In-Reply-To: <114645@nixpkgs.nixlore.dev>
References: <114645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114645#issuecomment-788884680
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114645` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages built:

- lutris
- lutris-free
- lutris-unwrapped
- pipelight

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

lutris-free:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris:

warning: unused-argument
Unused argument: `paths`.
Near pkgs/build-support/trivial-builders.nix:284:12:
```
    |
284 |          , paths
    |            ^
```
lutris-unwrapped:

warning: no-python-tests
Test runner could not discover any test cases: ‘Ran 0 tests in 0.000s’
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-python-tests.md
