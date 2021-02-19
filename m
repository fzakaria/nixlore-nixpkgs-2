From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/34] collection: remove stale substituteInPlace, many unused input
Date: Fri, 19 Feb 2021 09:54:57 +0000
Message-ID: <113674.c781967018@nixpkgs.nixlore.dev>
In-Reply-To: <113674@nixpkgs.nixlore.dev>
References: <113674@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113674#issuecomment-781967018
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113674` at aee42549 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- smbnetfs <https://gist.github.com/044946aec54745214db92642050cfea6>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/smbnetfs/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 113674` at aee42549 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- smbnetfs <https://gist.github.com/20dee82be03d8894507c604e85fc0881>

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/filesystems/smbnetfs/default.nix:18:5:
```
   |
18 |     license = licenses.gpl2;
   |     ^
```
