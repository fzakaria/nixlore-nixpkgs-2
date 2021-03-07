From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.cairocffi: 1.1.0 -> 1.2.0
Date: Sun, 07 Mar 2021 02:56:06 +0000
Message-ID: <115305.c792182072@nixpkgs.nixlore.dev>
In-Reply-To: <115305@nixpkgs.nixlore.dev>
References: <115305@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115305#issuecomment-792182072
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115305` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

17 packages built:

- mirage-im
- python38Packages.cairocffi
- python38Packages.cairosvg
- python38Packages.graphite-web
- python38Packages.graphite_api
- python38Packages.influxgraph
- python38Packages.pygal
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cairocffi
- python39Packages.cairosvg
- python39Packages.graphite-web
- python39Packages.graphite_api
- python39Packages.influxgraph
- python39Packages.pygal
- qtile
- sourcehut.metasrht

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

mirage-im:

warning: unclear-gpl
`lgpl3` is a deprecated license, check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/instant-messengers/mirage/default.nix:53:5:
```
   |
53 |     license = licenses.lgpl3;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
