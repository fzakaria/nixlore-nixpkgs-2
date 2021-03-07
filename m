From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages.cairosvg: 2.5.1 -> 2.5.2; pythonPackages.celery: add missing requirement
Date: Sun, 07 Mar 2021 02:31:55 +0000
Message-ID: <115307.c792175698@nixpkgs.nixlore.dev>
In-Reply-To: <115307@nixpkgs.nixlore.dev>
References: <115307@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115307#issuecomment-792175698
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 115307` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- python38Packages.flower
- python39Packages.flower

23 packages built:

- mirage-im
- python38Packages.cairosvg
- python38Packages.celery
- python38Packages.django-raster
- python38Packages.djmail
- python38Packages.pygal
- python38Packages.weasyprint
- xml2rfc (python38Packages.xml2rfc)
- python39Packages.cairosvg
- python39Packages.celery
- python39Packages.django-raster
- python39Packages.djmail
- python39Packages.pygal
- sourcehut.buildsrht
- sourcehut.dispatchsrht
- sourcehut.gitsrht
- sourcehut.hgsrht
- sourcehut.hubsrht
- sourcehut.listssrht
- sourcehut.mansrht
- sourcehut.metasrht
- sourcehut.pastesrht
- sourcehut.todosrht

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
