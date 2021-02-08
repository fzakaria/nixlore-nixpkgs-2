From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packaging request: Coin-or MIP and/or CyLP for mathematical optimization
Date: Mon, 08 Feb 2021 01:33:59 +0000
Message-ID: <112353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112353
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Project description**
I would love to be able to use the python `mip` and/or `cylp` package in nixos, from [Coin-Or](https://www.coin-or.org/). Both are packages for mathematical optimization.

* `mip`: https://www.python-mip.com/ is a high-level python package for mixed-integer programs
* `cylp`: https://github.com/coin-or/CyLP is a lower-level wrapper for the solvers.

I spent some time today trying to package both projects here: https://github.com/rmcgibbo/nixpkgs/tree/cylp, but I got stuck. With `mip`, I hit an issue that it depends on Cbc but ships pre-compiled binaries of Cbc, and I couldn't get it to work with the nixpkgs version of Cbc. I also couldn't get the pre-compiled versions of Cbc to work because of glibc version number issues (not surprising).
With cylp, it seemed to crash for me during testing with a segfault, and I wasn't able to figure out whether this was a nix issue or an upstream issue, and wasn't sure how to debug it.

Any help would be appreciated.

Both packages are available under the eclipse public license.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/112353
