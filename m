From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.fluent-logger: 0.9.6 -> 0.10.0
Date: Sat, 13 Mar 2021 01:18:11 +0000
Message-ID: <116120.c797840640@nixpkgs.nixlore.dev>
In-Reply-To: <116120@nixpkgs.nixlore.dev>
References: <116120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116120#issuecomment-797840640
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116120` at 4839412e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.fluent-logger <https://gist.github.com/76c7abe309d1c6fa18dcb8bb98f10f7a>
- python39Packages.fluent-logger <https://gist.github.com/2c475efc6909a31bc9d43aa9072d55d6>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/fluent-logger/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
