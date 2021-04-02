From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ddcutil: use nixos paths for kernel modules
Date: Fri, 02 Apr 2021 22:28:12 +0000
Message-ID: <118362.c812740461@nixpkgs.nixlore.dev>
In-Reply-To: <118362@nixpkgs.nixlore.dev>
References: <118362@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118362#issuecomment-812740461
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118362` at fcea5552 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  6 packages built successfully:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)

--------

Result of `nixpkgs-review pr 118362` at fcea5552 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages marked as broken and skipped:

- libsForQt512.powerdevil
- libsForQt514.powerdevil

  6 packages built successfully:

- clight
- clightd
- ddcui
- ddcutil
- enlightenment.enlightenment
- libsForQt5.powerdevil (libsForQt515.powerdevil ,plasma5Packages.powerdevil)

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/ddcutil/default.nix:29:5:
```
   |
29 |     license     = licenses.gpl2;
   |     ^
```
