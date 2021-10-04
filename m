From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gpsd: patch dependent packages to be compatible with version in nixpkgs
Date: Mon, 04 Oct 2021 20:45:03 +0000
Message-ID: <140523.c933841511@nixpkgs.nixlore.dev>
In-Reply-To: <140523@nixpkgs.nixlore.dev>
References: <140523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140523#issuecomment-933841511
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140523` at 55bf1692 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages skipped due to time constraints:

- calligra
- digikam
- kexi
- libsForQt512.kreport
- libsForQt512.marble
- libsForQt514.kreport
- libsForQt514.marble

  4 packages built successfully:

- foxtrotgps
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- zombietrackergps

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ lgpl21 gpl3 ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:51:9:
```
   |
51 |         meta =
   |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ lgpl21 gpl3 ];
   |     ^
```
--------

Result of `nixpkgs-review pr 140523` at 55bf1692 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages skipped due to time constraints:

- calligra
- digikam
- kexi
- libsForQt512.kreport
- libsForQt512.marble
- libsForQt514.kreport
- libsForQt514.marble

  4 packages built successfully:

- foxtrotgps
- libsForQt5.kreport (libsForQt515.kreport ,plasma5Packages.kreport)
- libsForQt5.marble (libsForQt515.marble ,plasma5Packages.marble)
- zombietrackergps

  3 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, please check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ lgpl21 gpl3 ];
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:51:9:
```
   |
51 |         meta =
   |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, please check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/marble.nix:13:5:
```
   |
13 |     license = with lib.licenses; [ lgpl21 gpl3 ];
   |     ^
```
