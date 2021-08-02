From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] psutils: replace name with pname&version
Date: Mon, 02 Aug 2021 10:01:20 +0000
Message-ID: <132398.c890895141@nixpkgs.nixlore.dev>
In-Reply-To: <132398@nixpkgs.nixlore.dev>
References: <132398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132398#issuecomment-890895141
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132398` at 65fb0f39 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages skipped due to time constraints:

- epson-alc1100
- mfc9140cdncupswrapper

  1 package built successfully:

- psutils

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/tools/typesetting/psutils/default.nix:12:3:
```
   |
12 |   configurePhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/typesetting/psutils/default.nix:22:3:
```
   |
22 |   meta = with lib; {
   |   ^
```
