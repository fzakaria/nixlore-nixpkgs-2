From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kdeApplications.kamoso: init at 20.12.1
Date: Wed, 03 Mar 2021 10:55:14 +0000
Message-ID: <114969.c789625776@nixpkgs.nixlore.dev>
In-Reply-To: <114969@nixpkgs.nixlore.dev>
References: <114969@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114969#issuecomment-789625776
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114969` at 153e8491 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kamoso <https://gist.github.com/5214a1890cb88aeec4563945b710fbce>

  2 packages built:

- libsForQt5.kamoso <https://gist.github.com/0bd9fd65758a1095b4156467bb843527> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt514.kamoso <https://gist.github.com/3466d9dbdef82b286d288b835b815f2c>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kamoso.nix:21:3:
```
   |
21 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kamoso.nix:21:3:
```
   |
21 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
--------

Result of `nixpkgs-review pr 114969` at 153e8491 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- libsForQt512.kamoso <https://gist.github.com/73128a49778d651e8698da89e3b02d91>

  2 packages built:

- libsForQt5.kamoso <https://gist.github.com/480cd95da7a95ba1ffbb7e5e13e481cc> (libsForQt515.kamoso ,plasma5Packages.kamoso)
- libsForQt514.kamoso <https://gist.github.com/c3823961988802688526fa950de59257>

  3 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/kde/default.nix:48:9:
```
   |
48 |         meta = {
   |         ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kamoso.nix:21:3:
```
   |
21 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl21` is a deprecated license, check if project uses `lgpl21Plus` or `lgpl21Only` and change `meta.license` accordingly.

Near pkgs/applications/kde/kamoso.nix:21:3:
```
   |
21 |   meta.license = with lib.licenses; [ lgpl21 gpl3 ];
   |   ^
```
