From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] openzwave: use official version
Date: Sat, 03 Apr 2021 11:53:50 +0000
Message-ID: <118391.c812854906@nixpkgs.nixlore.dev>
In-Reply-To: <118391@nixpkgs.nixlore.dev>
References: <118391@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118391#issuecomment-812854906
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118391` at fa2926ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- home-assistant
- openzwave
- python38Packages.homeassistant-pyozw
- python38Packages.python_openzwave
- python39Packages.homeassistant-pyozw
- python39Packages.python_openzwave

--------

Result of `nixpkgs-review pr 118391` at fa2926ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- home-assistant
- openzwave
- python38Packages.homeassistant-pyozw
- python38Packages.python_openzwave
- python39Packages.homeassistant-pyozw
- python39Packages.python_openzwave

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'pcfile=/nix/store/i7sfbrfn7y5dhgd2k19ys0gv2scz64a1-pkg-config-wrapper-0.29.2' doesn't match anything in file '/nix/store/0sdhbsiqmir19prx0n6c8akcfs6hj5gq-openzwave-1.6/bin/ozw_config'
Near pkgs/development/libraries/openzwave/default.nix:61:0:
```
   |
61 |     description = "C++ library to control Z-Wave Networks via a USB Z-Wave Controller";
   | ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openzwave/default.nix:17:5:
```
   |
17 |     (fetchpatch {
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/openzwave/default.nix:63:5:
```
   |
63 |     license = licenses.gpl3;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/development/libraries/openzwave/default.nix:22:5:
```
   |
22 |     (fetchpatch {
   |     ^
```
