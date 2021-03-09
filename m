From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] librsb: init at 1.2.0.9
Date: Tue, 09 Mar 2021 00:42:56 +0000
Message-ID: <112264.c793208105@nixpkgs.nixlore.dev>
In-Reply-To: <112264@nixpkgs.nixlore.dev>
References: <112264@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112264#issuecomment-793208105
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 112264` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build and already failed to build on hydra master:

- librsb: plain log <https://termbin.com/r24r>  |  pretty log  <https://htmlpreview.github.io/?https://gist.githubusercontent.com/SuperSandroBot/97c006adb2772fcd0752d739a62bba96/raw/index.html>

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

librsb:

warning: attribute-typo
A likely typo in `FCFLAGS` argument was found, did you mean `CFLAGS`?

Near pkgs/development/libraries/librsb/default.nix:43:3:
```
   |
43 |   FCFLAGS = [ "-fPIC" "-Ofast" ];
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/attribute-typo.md
warning: unused-argument
Unused argument: `ntirpc`.
Near pkgs/development/libraries/librsb/default.nix:11:12:
```
   |
11 | , openmpi, ntirpc
   |            ^
```
