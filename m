From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gradle: 6.8.1 -> 6.8.3
Date: Tue, 23 Feb 2021 09:52:26 +0000
Message-ID: <114088.c784046493@nixpkgs.nixlore.dev>
In-Reply-To: <114088@nixpkgs.nixlore.dev>
References: <114088@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114088#issuecomment-784046493
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114088` at 072018e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  8 packages built:

- gradle <https://gist.github.com/ce4721a11e8ff6a42604045e8b3449e5> (gradle_6)
- gscan2pdf <https://gist.github.com/c50d9f8ea6219079d79e22584f49dbcb>
- impressive <https://gist.github.com/987462dd6fd5fe1899bd9f9f58470f2b>
- jadx <https://gist.github.com/2ed18620b4229e65253c56b993ede112>
- ma1sd <https://gist.github.com/2946eae84db17caf1c23cfaa7f7edad2>
- mucommander <https://gist.github.com/bb016a2e4e358c08a18ff62dcf55109f>
- mxisd <https://gist.github.com/8d44bead83c2d37944fafbdfdb714409>
- pdftk <https://gist.github.com/c7fdbe36756606cda2e24127315bf0b7>

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/gradle/default.nix:20:5:
```
   |
20 |     fixupPhase = if (!stdenv.isLinux) then ":" else
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/build-managers/gradle/default.nix:38:5:
```
   |
38 |     meta = {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gradle/default.nix:9:5:
```
  |
9 |     installPhase = ''
  |     ^
```
--------

Result of `nixpkgs-review pr 114088` at 072018e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  12 packages built:

- frostwire <https://gist.github.com/6018813e8dde0d3c12a7dbe5a2b263de>
- gradle <https://gist.github.com/bf51f9333b118aa7f79adfdb3fb4581c> (gradle_6)
- gscan2pdf <https://gist.github.com/3e4da414c6347bf1939e6895be2df2c5>
- impressive <https://gist.github.com/8c9e620f4a90c04199f56a35ec4fe234>
- jadx <https://gist.github.com/5c987d18b473c815d96c541ec962a209>
- ma1sd <https://gist.github.com/3722235bedeb41086b0db6ad6c3e1b81>
- mindustry <https://gist.github.com/66539055625680d62b92a6f3bbf49c6b>
- mindustry-server <https://gist.github.com/dcd7832b4b3feff329838b9d3f631c99>
- mindustry-wayland <https://gist.github.com/ab5ba932fbe8dd0f6c9d768b98f2187c>
- mucommander <https://gist.github.com/7eb9628a50b0d6e6c2fa8c844808bbf2>
- mxisd <https://gist.github.com/0ca650a2331ddd93062700c5c102ab84>
- pdftk <https://gist.github.com/fd2940f84e3c1f13469548e6c75c2c23>

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/development/tools/build-managers/gradle/default.nix:20:5:
```
   |
20 |     fixupPhase = if (!stdenv.isLinux) then ":" else
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/tools/build-managers/gradle/default.nix:38:5:
```
   |
38 |     meta = {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/build-managers/gradle/default.nix:9:5:
```
  |
9 |     installPhase = ''
  |     ^
```
