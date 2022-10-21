From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice: fix *.desktop files Exec commands
Date: Fri, 21 Oct 2022 11:27:35 +0000
Message-ID: <196994.c1286830527@nixpkgs.nixlore.dev>
In-Reply-To: <196994@nixpkgs.nixlore.dev>
References: <196994@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196994#issuecomment-1286830527
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 196994` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

12 packages built:

- jpsxdec
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- paperwork
- python310Packages.paperwork-backend
- python310Packages.paperwork-shell
- python39Packages.paperwork-backend
- python39Packages.paperwork-shell
- unoconv

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libreoffice-fresh:

got build log for '/nix/store/sr0bag0iy0dqdja404gkdvwi7yir84vs-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-fresh’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-fresh-unwrapped:

got build log for '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-fresh-unwrapped’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/base.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/calc.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/draw.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/impress.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/math.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/startcenter.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/writer.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.4' doesn't match anything in file '/nix/store/d1s2babi48pf8iwp2xgc28samzibnc93-libreoffice-7.4.2.3/share/applications/xsltfilter.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice:

got build log for '/nix/store/mrsqm6fqxgnz0wp8qp9a1flhfjkxjqbh-libreoffice-7.3.6.2' from 'daemon'
When evaluating attribute ‘libreoffice’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-qt:

got build log for '/nix/store/qc2830hqflb75g5c62psjqf4p3hyvxxq-libreoffice-7.4.2.3' from 'daemon'
When evaluating attribute ‘libreoffice-qt’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
libreoffice-unwrapped:

got build log for '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2' from 'daemon'
When evaluating attribute ‘libreoffice-unwrapped’:
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/base.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/calc.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/draw.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/impress.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/math.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/startcenter.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/writer.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: stale-substitute
Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'Exec=libreofficedev7.3' doesn't match anything in file '/nix/store/g11zwnzlyssi8qi036s4v8z1szmsbcja-libreoffice-7.3.6.2/share/applications/xsltfilter.desktop'
Near pkgs/applications/office/libreoffice/default.nix:578:
```
    |
578 |     description = "Comprehensive, professional-quality productivity suite, a variant of openoffice.org";
    | ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:89:3:
```
   |
89 | , commonsLogging
   |   ^
```
unoconv:

got build log for '/nix/store/7plfxdaf40a7pxbcqcc00fzfifk5cb7n-unoconv-0.9.0' from 'daemon'
When evaluating attribute ‘unoconv’:
warning: unclear-gpl
`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/text/unoconv/default.nix:36:5:
```
   |
36 |     license = licenses.gpl2;
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md
