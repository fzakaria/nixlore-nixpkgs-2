From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pcalc: 20141224 -> 20181202
Date: Sun, 18 Jul 2021 07:38:08 +0000
Message-ID: <130517.c882014225@nixpkgs.nixlore.dev>
In-Reply-To: <130517@nixpkgs.nixlore.dev>
References: <130517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130517#issuecomment-882014225
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130517` at d4b8356c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcalc

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/science/math/pcalc/default.nix:14:3:
```
   |
14 |   makeFlags = [ "DESTDIR= BINDIR=$(out)/bin" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/pcalc/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 130517` at d4b8356c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- pcalc

  2 suggestions:

- error: no-flags-spaces <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/no-flags-spaces.md>

`makeFlags` cannot contain spaces, please use `makeFlagsArray` in Bash.

Near pkgs/applications/science/math/pcalc/default.nix:14:3:
```
   |
14 |   makeFlags = [ "DESTDIR= BINDIR=$(out)/bin" ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/science/math/pcalc/default.nix:22:5:
```
   |
22 |     license = licenses.gpl2;
   |     ^
```
