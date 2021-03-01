From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pyuv: 1.2.0 -> 1.4.0
Date: Mon, 01 Mar 2021 11:27:48 +0000
Message-ID: <114738.c787876006@nixpkgs.nixlore.dev>
In-Reply-To: <114738@nixpkgs.nixlore.dev>
References: <114738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114738#issuecomment-787876006
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114738` at 970328b6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- powerline <https://gist.github.com/4347525ce19a97f1d4fb6b92a4cfc243> (python38Packages.powerline)
- python37Packages.powerline <https://gist.github.com/e0db0f74c4b607cd68476880538c8b18>
- python37Packages.pyuv <https://gist.github.com/8bfba53e9c88ecc6f556500452ceb886>
- python38Packages.pyuv <https://gist.github.com/5de8c490007ed4e6263d650893eebbd8>
- python39Packages.powerline <https://gist.github.com/55a86847e672a2df14907dcba5d151c8>
- python39Packages.pyuv <https://gist.github.com/745548bc08e5f2059a06cbde40ef9032>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyuv/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
--------

Result of `nixpkgs-review pr 114738` at 970328b6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built:

- powerline <https://gist.github.com/bcc54d20bc37ec3df0553b2bd33bb806> (python38Packages.powerline)
- python37Packages.powerline <https://gist.github.com/22aa04624f5f36a72d8f2ed55de6acd9>
- python37Packages.pyuv <https://gist.github.com/1c6c66eacbbf133d00f25e18324c2edb>
- python38Packages.pyuv <https://gist.github.com/41cbdd785ab600759b4ade37b1ccd7a7>
- python39Packages.powerline <https://gist.github.com/3559c5ab130f875d59c07b6236bde023>
- python39Packages.pyuv <https://gist.github.com/81162c259473011b55fe0833f9853180>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/pyuv/default.nix:26:3:
```
   |
26 |   meta = with lib; {
   |   ^
```
