From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cifs-utils: 6.12 -> 6.13
Date: Wed, 28 Apr 2021 03:51:11 +0000
Message-ID: <120966.c828122217@nixpkgs.nixlore.dev>
In-Reply-To: <120966@nixpkgs.nixlore.dev>
References: <120966@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120966#issuecomment-828122217
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120966` at 82145d5f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- autofs5
- cifs-utils
- rmount
- roon-server
- sssd

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/os-specific/linux/cifs-utils/default.nix:27:5:
```
   |
27 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/os-specific/linux/cifs-utils/default.nix:23:3:
```
   |
23 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 120966` at 82145d5f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  5 packages built successfully:

- autofs5
- cifs-utils
- rmount
- roon-server
- sssd
