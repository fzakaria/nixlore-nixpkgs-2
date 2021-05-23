From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] elfkickers: 3.1a -> 3.2
Date: Sun, 23 May 2021 18:09:33 +0000
Message-ID: <124178.c846602720@nixpkgs.nixlore.dev>
In-Reply-To: <124178@nixpkgs.nixlore.dev>
References: <124178@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124178#issuecomment-846602720
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124178` at bd365579 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elfkickers

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/elfkickers/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2;
   |     ^
```
- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/development/tools/misc/elfkickers/default.nix:12:3:
```
   |
12 |   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc prefix=$(out)" ];
   |   ^
```
--------

Result of `nixpkgs-review pr 124178` at bd365579 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elfkickers

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/development/tools/misc/elfkickers/default.nix:12:3:
```
   |
12 |   makeFlags = [ "CC=${stdenv.cc.targetPrefix}cc prefix=$(out)" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/tools/misc/elfkickers/default.nix:20:5:
```
   |
20 |     license = licenses.gpl2;
   |     ^
```
