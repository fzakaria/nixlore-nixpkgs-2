From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python37Packages.gspread: 3.6.0 -> 3.7.0
Date: Sat, 20 Feb 2021 11:53:35 +0000
Message-ID: <113768.c782613720@nixpkgs.nixlore.dev>
In-Reply-To: <113768@nixpkgs.nixlore.dev>
References: <113768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113768#issuecomment-782613720
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113768` at cb524ac2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- python39Packages.gspread

  2 packages built:

- python37Packages.gspread <https://gist.github.com/ee729c55150779fd213684dc192ab227>
- python38Packages.gspread <https://gist.github.com/635ca2ee55a624fd1b11ff3c1a17f927>

  1 suggestion:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/python-modules/gspread/default.nix:20:3:
```
   |
20 |   meta = with lib; {
   |   ^
```
