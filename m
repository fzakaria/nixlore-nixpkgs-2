From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] yabridge, yabridgectl: 3.0.0 -> 3.0.1
Date: Sat, 27 Feb 2021 13:18:53 +0000
Message-ID: <114476.c787071660@nixpkgs.nixlore.dev>
In-Reply-To: <114476@nixpkgs.nixlore.dev>
References: <114476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114476#issuecomment-787071660
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114476` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- yabridge
- yabridgectl

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

yabridge:

warning: missing-phase-hooks
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/audio/yabridge/default.nix:112:3:
```
    |
112 |   installPhase = ''
    |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
