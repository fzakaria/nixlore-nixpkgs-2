From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] elinks: 0.14.0 -> 0.14.1
Date: Mon, 31 May 2021 03:39:44 +0000
Message-ID: <125029.c851146544@nixpkgs.nixlore.dev>
In-Reply-To: <125029@nixpkgs.nixlore.dev>
References: <125029@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125029#issuecomment-851146544
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125029` at 3a4f245d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elinks

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/networking/browsers/elinks/default.nix:57:5:
```
   |
57 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/networking/browsers/elinks/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, ncurses, xlibsWrapper, bzip2, zlib
  |                                 ^
```
--------

Result of `nixpkgs-review pr 125029` at 3a4f245d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- elinks
