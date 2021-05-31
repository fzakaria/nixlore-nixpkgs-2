From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cinnamon.cinnamon-translations: 4.8.3 -> 5.0.0
Date: Mon, 31 May 2021 13:30:52 +0000
Message-ID: <125084.c851493936@nixpkgs.nixlore.dev>
In-Reply-To: <125084@nixpkgs.nixlore.dev>
References: <125084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125084#issuecomment-851493936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125084` at 2f89ce11 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-gsettings-overrides
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cinnamon-translations
- cinnamon.nemo

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-translations/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/cinnamon/cinnamon-translations/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 125084` at 2f89ce11 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  7 packages built successfully:

- cinnamon.cinnamon-common
- cinnamon.cinnamon-control-center
- cinnamon.cinnamon-screensaver
- cinnamon.cinnamon-session
- cinnamon.cinnamon-settings-daemon
- cinnamon.cinnamon-translations
- cinnamon.nemo

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/desktops/cinnamon/cinnamon-translations/default.nix:29:5:
```
   |
29 |     license = licenses.gpl2;
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/cinnamon/cinnamon-translations/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
