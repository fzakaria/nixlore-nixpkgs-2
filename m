From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bazel: add execlog parser
Date: Tue, 16 Mar 2021 11:28:41 +0000
Message-ID: <111975.c800179311@nixpkgs.nixlore.dev>
In-Reply-To: <111975@nixpkgs.nixlore.dev>
References: <111975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111975#issuecomment-800179311
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 111975` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

10 packages marked as broken and skipped:

- gvisor
- python38Packages.arviz
- python38Packages.dm-sonnet
- python38Packages.graph_nets
- python38Packages.optuna
- python38Packages.pymc3
- python38Packages.rl-coach
- python39Packages.dm-sonnet
- python39Packages.graph_nets
- python39Packages.rl-coach

  4 packages failed to build and are new build failures:

- bazel: plain log <https://termbin.com/t9n7>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/5fff5265cc5583c4a0002945378976e5/raw/index.html>
- (bazel_3): log was empty
- bazel-remote: log was empty
- bazel-watcher: log was empty

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

bazel:

warning: attribute-typo
A likely typo in `preBuildPhase` argument was found, did you mean `preBuildPhases` or `buildPhase`?

Near pkgs/development/tools/build-managers/bazel/bazel_3/default.nix:516:3:
```
    |
516 |   preBuildPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
