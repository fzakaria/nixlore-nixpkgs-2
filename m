From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] angr dependencies: 9.0.5739 -> 9.0.5903
Date: Tue, 23 Feb 2021 15:18:18 +0000
Message-ID: <114046.c784275897@nixpkgs.nixlore.dev>
In-Reply-To: <114046@nixpkgs.nixlore.dev>
References: <114046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114046#issuecomment-784275897
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114046` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build and already failed to build on hydra master:

- python37Packages.ailment: log was empty
- python37Packages.pyvex: plain log <https://termbin.com/l5pb>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/c7eb995db53ff4abcaab925e3e1a0145/raw/index.html>
- python38Packages.ailment: log was empty
- python38Packages.pyvex: plain log <https://termbin.com/q3rp>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/271c7aed5a9c361925667a428675e019/raw/index.html>
- python39Packages.ailment: log was empty
- python39Packages.pyvex: plain log <https://termbin.com/c1ql>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/0a92d3fcc3499b9fb0d0ed07f3ad0026/raw/index.html>

6 packages built:

- python37Packages.archinfo
- python37Packages.claripy
- python38Packages.archinfo
- python38Packages.claripy
- python39Packages.archinfo
- python39Packages.claripy

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

python37Packages.ailment:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python38Packages.ailment:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md

python39Packages.ailment:

Add a `checkPhase` for tests, or at least `pythonImportsCheck`.

See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/python-include-tests.md
