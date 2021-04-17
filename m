From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] inxi: 3.3.03-1 -> 3.3.04-1 and remove myself as maintainer
Date: Sat, 17 Apr 2021 17:58:58 +0000
Message-ID: <119729.c821862244@nixpkgs.nixlore.dev>
In-Reply-To: <119729@nixpkgs.nixlore.dev>
References: <119729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119729#issuecomment-821862244
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119729` at 590fa800 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  14 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- inxi
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xplayer

--------

Result of `nixpkgs-review pr 119729` at 590fa800 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  15 packages built successfully:

- blueberry
- cinnamon.cinnamon-common
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cjs
- cinnamon.nemo
- cinnamon.warpinator
- cinnamon.xapps
- cinnamon.xviewer
- inxi
- python38Packages.xapp
- python39Packages.xapp
- xed-editor
- xplayer

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/system/inxi/default.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/tools/system/inxi/default.nix:60:5:
```
   |
60 |     maintainers = with maintainers; [ ];
   |     ^
```
