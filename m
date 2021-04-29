From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libgpiod: 1.6.2 -> 1.6.3
Date: Thu, 29 Apr 2021 21:10:03 +0000
Message-ID: <121205.c829598412@nixpkgs.nixlore.dev>
In-Reply-To: <121205@nixpkgs.nixlore.dev>
References: <121205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121205#issuecomment-829598412
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121205` at 07484adf run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libgpiod
- python38Packages.libgpiod
- python39Packages.libgpiod

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl2` is a deprecated license, please check if project uses `lgpl2Plus` or `lgpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libgpiod/default.nix:41:5:
```
   |
41 |     license = licenses.lgpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 121205` at 07484adf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- libgpiod
- python38Packages.libgpiod
- python39Packages.libgpiod
