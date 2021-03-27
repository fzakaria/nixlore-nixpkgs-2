From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [20.09] libmspack: 0.7.1alpha -> 0.10.1alpha
Date: Sat, 27 Mar 2021 19:09:57 +0000
Message-ID: <117822.c808788316@nixpkgs.nixlore.dev>
In-Reply-To: <117822@nixpkgs.nixlore.dev>
References: <117822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117822#issuecomment-808788316
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117822` at 29d29d0f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages skipped due to time constraints:

- evolution-ews
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- odpdown
- unoconv

  2 packages built successfully:

- clamav
- libmspack

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmspack/default.nix:12:3:
```
   |
12 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmspack/default.nix:15:5:
```
   |
15 |     license = lib.licenses.lgpl2Only;
   |     ^
```
--------

Result of `nixpkgs-review pr 117822` at 29d29d0f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages skipped due to time constraints:

- evolution-ews
- libreoffice (libreoffice-still)
- libreoffice-fresh
- libreoffice-fresh-unwrapped
- libreoffice-qt
- libreoffice-unwrapped (libreoffice-still-unwrapped)
- odpdown
- unoconv

  4 packages built successfully:

- clamav
- libmspack
- open-vm-tools
- open-vm-tools-headless

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libmspack/default.nix:12:3:
```
   |
12 |   meta = {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libmspack/default.nix:15:5:
```
   |
15 |     license = lib.licenses.lgpl2Only;
   |     ^
```
