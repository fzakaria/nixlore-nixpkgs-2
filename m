From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] trilium: 0.43.4 -> 0.45.10
Date: Wed, 03 Mar 2021 12:51:21 +0000
Message-ID: <114844.c789692528@nixpkgs.nixlore.dev>
In-Reply-To: <114844@nixpkgs.nixlore.dev>
References: <114844@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114844#issuecomment-789692528
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 114844` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages built:

- trilium-desktop
- trilium-server

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

trilium-desktop:

warning: unclear-gpl
`agpl3` is a deprecated license, check if project uses `agpl3Plus` or `agpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/office/trilium/default.nix:17:5:
```
   |
17 |     license = licenses.agpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
