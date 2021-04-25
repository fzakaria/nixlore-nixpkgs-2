From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] avfs: 1.1.3 -> 1.1.4
Date: Sun, 25 Apr 2021 19:39:30 +0000
Message-ID: <120624.c826378509@nixpkgs.nixlore.dev>
In-Reply-To: <120624@nixpkgs.nixlore.dev>
References: <120624@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120624#issuecomment-826378509
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120624` at db381efa run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- avfs

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/avfs/default.nix:24:5:
```
   |
24 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/filesystems/avfs/default.nix:20:3:
```
   |
20 |   meta = {
   |   ^
```
--------

Result of `nixpkgs-review pr 120624` at db381efa run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- avfs
