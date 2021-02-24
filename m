From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] onionshare: 2.2 -> 2.3.1
Date: Wed, 24 Feb 2021 10:13:55 +0000
Message-ID: <103844.c784966396@nixpkgs.nixlore.dev>
In-Reply-To: <103844@nixpkgs.nixlore.dev>
References: <103844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103844#issuecomment-784966396
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 103844` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package marked as broken and skipped:

- onionshare-gui

  1 package failed to build and already failed to build on hydra master:

- onionshare: plain log <https://termbin.com/mr2co>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/93cba66a068ea4b693df51baa2ef0183/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

onionshare:

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/onionshare/default.nix:65:7:
```
   |
65 |       (substituteAll {
   |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/networking/onionshare/default.nix:103:7:
```
    |
103 |       (substituteAll {
    |       ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
Unused argument: `stdenv`.
Near pkgs/applications/networking/onionshare/default.nix:4:3:
```
  |
4 |   stdenv,
  |   ^
```
Unused argument: `pysocks`.
Near pkgs/applications/networking/onionshare/default.nix:16:3:
```
   |
16 |   pysocks,
   |   ^
```
