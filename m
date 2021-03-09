From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libsForQt5.qtutilities: 6.3.0 -> 6.3.3
Date: Tue, 09 Mar 2021 09:58:37 +0000
Message-ID: <115497.c793648235@nixpkgs.nixlore.dev>
In-Reply-To: <115497@nixpkgs.nixlore.dev>
References: <115497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115497#issuecomment-793648235
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115497` at 8c28abaf run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- libsForQt5.qtutilities <https://gist.github.com/878befa3e38b71dc85fc3d3e71588e3c> (libsForQt515.qtutilities ,plasma5Packages.qtutilities)
- libsForQt512.qtutilities <https://gist.github.com/25dbeec6e044e59e541486c268c9933c>
- libsForQt514.qtutilities <https://gist.github.com/8c626fe621341eb640a675bab0d6de39>
- syncthingtray <https://gist.github.com/74f94ba7d956b02305e5bad83ed5c479>
- syncthingtray-minimal <https://gist.github.com/947cf76c2b6a9ca4235a4110f8dfc668>
- tageditor <https://gist.github.com/81a0e9964ecdfd923132d4a6b078d7b0>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/qtutilities/default.nix:30:5:
```
   |
30 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `pkg-config`.
Near pkgs/development/libraries/qtutilities/default.nix:8:3:
```
  |
8 | , pkg-config
  |   ^
```
