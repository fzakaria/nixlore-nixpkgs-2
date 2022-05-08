From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libreoffice-fresh: 7.2.5.2 -> 7.3.3.2
Date: Sun, 08 May 2022 20:52:55 +0000
Message-ID: <172088.c1120485262@nixpkgs.nixlore.dev>
In-Reply-To: <172088@nixpkgs.nixlore.dev>
References: <172088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172088#issuecomment-1120485262
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).

Result of `nixpkgs-review pr 172088` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  10 packages failed to build and already failed to build on hydra master:

- jpsxdec: log was empty
- libreoffice: log was empty
- libreoffice-qt: log was empty
- libreoffice-still-unwrapped: log was empty
- paperwork: log was empty
- python310Packages.paperwork-backend: log was empty
- python310Packages.paperwork-shell: log was empty
- python39Packages.paperwork-backend: log was empty
- python39Packages.paperwork-shell: log was empty
- unoconv: log was empty

  3 packages failed to build and are new build failures:

- (libreoffice-still): log was empty
- openlp: log was empty
- openlpFull: log was empty

2 packages built:

- libreoffice-fresh
- libreoffice-fresh-unwrapped

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

libreoffice-fresh:

got build log for '/nix/store/inp3rq42n5jhi6c1knri8cq68hiiayfs-libreoffice-7.3.3.2' from 'daemon'
When evaluating attribute ‘libreoffice-fresh’:
warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:14:8:
```
   |
14 | , gdb, commonsLogging, librdf_rasqal, wrapGAppsHook
   |        ^
```
libreoffice:

warning: unused-argument
Unused argument: `commonsLogging`.
Near pkgs/applications/office/libreoffice/default.nix:14:8:
```
   |
14 | , gdb, commonsLogging, librdf_rasqal, wrapGAppsHook
   |        ^
```
