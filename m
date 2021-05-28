From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fio: 3.26 -> 3.27
Date: Fri, 28 May 2021 15:50:31 +0000
Message-ID: <124765.c850511906@nixpkgs.nixlore.dev>
In-Reply-To: <124765@nixpkgs.nixlore.dev>
References: <124765@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124765#issuecomment-850511906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124765` at 1f8ddace run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- fio
- xfstests

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/system/fio/default.nix:40:5:
```
   |
40 |     license = licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/fio/default.nix:37:3:
```
   |
37 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 124765` at 1f8ddace run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- fio
- xfstests
