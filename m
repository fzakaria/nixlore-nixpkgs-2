From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpoly: fix darwin build
Date: Fri, 21 May 2021 23:48:50 +0000
Message-ID: <123933.c846312445@nixpkgs.nixlore.dev>
In-Reply-To: <123933@nixpkgs.nixlore.dev>
References: <123933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123933#issuecomment-846312445
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123933` at 81788c8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- bluespec
- yosys-bluespec

  16 packages built successfully:

- glasgow (python38Packages.glasgow)
- haskellPackages.linearEqSolver
- haskellPackages.sbv
- haskellPackages.verifiable-expressions
- libpoly
- maude
- python38Packages.manticore
- python38Packages.nmigen
- python38Packages.nmigen-boards
- python38Packages.nmigen-soc
- python39Packages.glasgow
- python39Packages.manticore
- python39Packages.nmigen
- python39Packages.nmigen-boards
- python39Packages.nmigen-soc
- yices

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/science/logic/poly/default.nix:31:5:
```
   |
31 |     license = licenses.lgpl3;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/science/logic/poly/default.nix:28:3:
```
   |
28 |   meta = with lib; {
   |   ^
```
