From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sherpa: fix on darwin
Date: Sat, 27 Feb 2021 13:09:54 +0000
Message-ID: <114417.c787070555@nixpkgs.nixlore.dev>
In-Reply-To: <114417@nixpkgs.nixlore.dev>
References: <114417@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114417#issuecomment-787070555
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114417` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

1 package built:

- sherpa

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

sherpa:

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/physics/sherpa/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
