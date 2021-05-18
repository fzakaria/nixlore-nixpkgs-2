From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/30] [staging-next] merge master into staging next
Date: Tue, 18 May 2021 18:57:42 +0000
Message-ID: <123556.c843452146@nixpkgs.nixlore.dev>
In-Reply-To: <123556@nixpkgs.nixlore.dev>
References: <123556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123556#issuecomment-843452146
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123556` at e54207e3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages marked as broken and skipped:

- bitkeeper
- bless
- flamerobin
- wt
- wt3
- wt4

  3 packages skipped due to time constraints:

- ccache
- ccacheStdenv
- virt-manager-qt

  36 packages built successfully:

- cargo-release
- celluloid
- firebird_4
- libtomcrypt
- lxqt.compton-conf
- lxqt.libfm-qt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.screengrab
- notejot
- rig
- taxi

  4 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'LT:=glibtool' doesn't match anything in file 'makefile.shared'
Near pkgs/development/libraries/libtomcrypt/default.nix:40:0:
```
   |
40 |     description = "A fairly comprehensive, modular and portable cryptographic toolkit";
   | ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/rig/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libtomcrypt/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libtomcrypt/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
--------

Result of `nixpkgs-review pr 123556` at e54207e3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package marked as broken and skipped:

- bitkeeper

  3 packages failed to build:

- fileshelter <https://gist.github.com/c0c9102eed9190573f5fdc08bf12a4ad>
- wt <https://gist.github.com/054e8933e5d51b89dd95d89cb53764a6> (wt4)
- wt3 <https://gist.github.com/41fd82d573ae0f3bbf9c90324bf6c134>

  5 packages skipped due to time constraints:

- ccache
- ccacheStdenv
- ccacheWrapper
- tests.trivial
- virt-manager-qt

  42 packages built successfully:

- bless
- cargo-release
- celluloid
- firebird (firebird_3)
- firebird_2_5
- firebird_4
- flamerobin
- libtomcrypt
- lumpy
- lxqt.compton-conf
- lxqt.libfm-qt
- lxqt.liblxqt
- lxqt.libqtxdg
- lxqt.libsysstat
- lxqt.lximage-qt
- lxqt.lxqt-about
- lxqt.lxqt-admin
- lxqt.lxqt-archiver
- lxqt.lxqt-build-tools
- lxqt.lxqt-config
- lxqt.lxqt-globalkeys
- lxqt.lxqt-notificationd
- lxqt.lxqt-openssh-askpass
- lxqt.lxqt-panel
- lxqt.lxqt-policykit
- lxqt.lxqt-powermanagement
- lxqt.lxqt-qtplugin
- lxqt.lxqt-runner
- lxqt.lxqt-session
- lxqt.lxqt-sudo
- lxqt.lxqt-themes
- lxqt.obconf-qt
- lxqt.pavucontrol-qt
- pcmanfm-qt (lxqt.pcmanfm-qt)
- lxqt.qps
- lxqt.qterminal
- lxqt.qtermwidget
- lxqt.screengrab
- notejot
- rig
- samblaster
- taxi

  8 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/editors/bless/default.nix:61:5:
```
   |
61 |     license = licenses.gpl2;
   |     ^
```
- warning: unused-argument

Unused argument: `stdenv`.
Near pkgs/desktops/lxqt/lxqt-build-tools/default.nix:2:3:
```
  |
2 | , stdenv
  |   ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/development/libraries/libtomcrypt/default.nix:38:3:
```
   |
38 |   meta = with lib; {
   |   ^
```
- warning: build-tools-in-build-inputs <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/build-tools-in-build-inputs.md>

unzip is a build tool so it likely goes to `nativeBuildInputs`, not `buildInputs`.

Near pkgs/servers/firebird/default.nix:81:5:
```
   |
81 |     buildInputs = base.buildInputs ++ [ zlib unzip libtommath libtomcrypt ];
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/rig/default.nix:29:5:
```
   |
29 |     license = lib.licenses.gpl2;
   |     ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/development/libraries/libtomcrypt/default.nix:13:5:
```
   |
13 |     (fetchpatch {
   |     ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'LT:=glibtool' doesn't match anything in file 'makefile.shared'
Near pkgs/development/libraries/libtomcrypt/default.nix:40:0:
```
   |
40 |     description = "A fairly comprehensive, modular and portable cryptographic toolkit";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/biology/samblaster/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
