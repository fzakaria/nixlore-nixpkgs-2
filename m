From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] paperless-ngx: Upgrade tesseract; python3Packages.ocrmypdf: Upgrade tesseract
Date: Wed, 21 Sep 2022 19:52:40 +0000
Message-ID: <192249.c1254158133@nixpkgs.nixlore.dev>
In-Reply-To: <192249@nixpkgs.nixlore.dev>
References: <192249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192249#issuecomment-1254158133
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 192249` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

2 packages marked as broken and skipped:

- paperless
- paperless-ng

  1 package failed to build and are new build failure:

- gscan2pdf: plain log <https://termbin.com/iuq1>

5 packages built:

- ocrmypdf (python310Packages.ocrmypdf)
- paperless-ngx
- pdfsandwich
- python39Packages.ocrmypdf
- unpaper

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

pdfsandwich:

got build log for '/nix/store/01y405kq8ms73l191wakpwfcfvw0nr5q-pdfsandwich-0.1.7' from 'daemon'
When evaluating attribute ‘pdfsandwich’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/typesetting/pdfsandwich/default.nix:27:5:
```
   |
27 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md

unpaper:

got build log for '/nix/store/ga8f7shb6xy7pnivr4nzpvlmvwlsl95d-unpaper-7.0.0' from 'daemon'
When evaluating attribute ‘unpaper’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/graphics/unpaper/default.nix:54:5:
```
   |
54 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
