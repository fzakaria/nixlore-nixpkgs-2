From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.robotframework-tools, python3Packages.zetup: fix build
Date: Mon, 15 Feb 2021 12:45:07 +0000
Message-ID: <113197.c779200613@nixpkgs.nixlore.dev>
In-Reply-To: <113197@nixpkgs.nixlore.dev>
References: <113197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113197#issuecomment-779200613
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113197` at 034d6524 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages failed to build:

- python37Packages.robotframework-tools <https://gist.github.com/10b003cc3786281c9a74eb3aec20d5c3>
- python38Packages.robotframework-tools <https://gist.github.com/cdbb6f018bca33729040a992ab15f94e>
- python39Packages.robotframework-tools <https://gist.github.com/3b9de5e474add9b43dcb05abc9610c85>

  9 packages built:

- python37Packages.modeled <https://gist.github.com/a7c2cb5d9ad3e61810cfdcec03094e1e>
- python37Packages.moretools <https://gist.github.com/6ca130b75d21c53b567a966a7054f94f>
- python37Packages.zetup <https://gist.github.com/8f10a02e3373c42301050bcf469dea31>
- python38Packages.modeled <https://gist.github.com/c11a3fdff44bdd70d3d5ea15cac3e523>
- python38Packages.moretools <https://gist.github.com/e7a4b1b664655102cbaea74fb5e6b41c>
- python38Packages.zetup <https://gist.github.com/c8af32937793275de8e34f38e1191bef>
- python39Packages.modeled <https://gist.github.com/8969cfe5f75c2fa01d166560bb92cbfa>
- python39Packages.moretools <https://gist.github.com/ff15c64cdfbc1ebcbe6c947f2b5ad40b>
- python39Packages.zetup <https://gist.github.com/8c18c78d7b643a2446ad28c46d8a2f2d>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/zetup/default.nix:39:3:
```
   |
39 |   meta = with lib; {
   |   ^
```
