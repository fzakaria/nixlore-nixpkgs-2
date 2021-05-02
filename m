From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] proton-caller: init at 2.2.3
Date: Sun, 02 May 2021 05:22:56 +0000
Message-ID: <121471.c830745439@nixpkgs.nixlore.dev>
In-Reply-To: <121471@nixpkgs.nixlore.dev>
References: <121471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121471#issuecomment-830745439
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121471` at 3b5b8822 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- proton-caller

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/misc/emulators/proton-caller/default.nix:29:5:
```
   |
29 |     license = licenses.gpl3;
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/misc/emulators/proton-caller/default.nix:1:8:
```
  |
1 | { lib, stdenv, fetchFromGitHub, rustPlatform, installShellFiles }:
  |        ^
```
--------

Result of `nixpkgs-review pr 121471` at 4b3c565d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- proton-caller
