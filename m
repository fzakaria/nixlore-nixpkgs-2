From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lsscsi: 0.31 -> 0.32
Date: Sat, 15 May 2021 06:01:06 +0000
Message-ID: <123063.c841606870@nixpkgs.nixlore.dev>
In-Reply-To: <123063@nixpkgs.nixlore.dev>
References: <123063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123063#issuecomment-841606870
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123063` at 64c09e7f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lsscsi

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'Makefile.in'
Near pkgs/os-specific/linux/lsscsi/default.nix:4:0:
```
  |
4 |   name = "lsscsi-0.32";
  | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lsscsi/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lsscsi/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 123063` at 64c09e7f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- lsscsi

  3 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr' doesn't match anything in file 'Makefile.in'
Near pkgs/os-specific/linux/lsscsi/default.nix:4:0:
```
  |
4 |   name = "lsscsi-0.32";
  | ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/lsscsi/default.nix:15:3:
```
   |
15 |   meta = with lib; {
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/lsscsi/default.nix:16:5:
```
   |
16 |     license = licenses.gpl2;
   |     ^
```
