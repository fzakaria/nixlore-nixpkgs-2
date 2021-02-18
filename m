From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/7]_kakounePlugins:_use_vim=E2=80=99s_update.py_scr?= =?utf-8?q?ipt_to_generate_plugins?=
Date: Thu, 18 Feb 2021 23:18:49 +0000
Message-ID: <108363.c781699059@nixpkgs.nixlore.dev>
In-Reply-To: <108363@nixpkgs.nixlore.dev>
References: <108363@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108363#issuecomment-781699059
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review with [nixpkgs-review-checks extension](https://github.com/SuperSandro2000/nixpkgs-review-checks). It is checked by a human on a best effort basis and does not build all packages (e.g. lumo, tensorflow or pytorch).
If you have any questions or problems please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108363` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

25 packages built:

- kakounePlugins.active-window-kak
- kakounePlugins.auto-pairs-kak
- kakounePlugins.case-kak
- kakounePlugins.connect-kak
- kakounePlugins.fzf-kak
- kakounePlugins.kak-ansi
- kakounePlugins.kak-plumb
- kakounePlugins.kakoune-buffer-switcher
- kakounePlugins.kakoune-buffers
- kakounePlugins.kakoune-easymotion
- kakounePlugins.kakoune-extra-filetypes
- kakounePlugins.kakoune-rainbow
- kakounePlugins.kakoune-registers
- kakounePlugins.kakoune-state-save
- kakounePlugins.kakoune-vertical-selection
- kakounePlugins.openscad-kak
- kakounePlugins.parinfer-rust
- kakounePlugins.powerline-kak
- kakounePlugins.prelude-kak
- kakounePlugins.quickscope-kak
- kakounePlugins.rep
- kakounePlugins.replace-mode-kak
- kakounePlugins.sleuth-kak
- kakounePlugins.tabs-kak
- spacevim

The following issues got detected with the above build packages.
Please fix at least the ones listed with your changed packages:

kakounePlugins.active-window-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:15:5:
```
   |
15 |     meta.homepage = "https://github.com/greenfork/active-window.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:15:5:
```
   |
15 |     meta.homepage = "https://github.com/greenfork/active-window.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.auto-pairs-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.case-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:19:5:
```
   |
19 |     meta.homepage = "https://gitlab.com/FlyingWombat/case.kak";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:19:5:
```
   |
19 |     meta.homepage = "https://gitlab.com/FlyingWombat/case.kak";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.connect-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:39:5:
```
   |
39 |     meta.homepage = "https://github.com/alexherbo2/connect.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:39:5:
```
   |
39 |     meta.homepage = "https://github.com/alexherbo2/connect.kak/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kak-ansi:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:46:5:
```
   |
46 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-buffers:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/Delapouite/kakoune-buffers/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/Delapouite/kakoune-buffers/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-buffer-switcher:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:63:5:
```
   |
63 |     meta.homepage = "https://github.com/occivink/kakoune-buffer-switcher/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:63:5:
```
   |
63 |     meta.homepage = "https://github.com/occivink/kakoune-buffer-switcher/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-easymotion:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:87:5:
```
   |
87 |     meta.homepage = "https://github.com/danr/kakoune-easymotion/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:87:5:
```
   |
87 |     meta.homepage = "https://github.com/danr/kakoune-easymotion/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-extra-filetypes:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:99:5:
```
   |
99 |     meta.homepage = "https://github.com/kakoune-editor/kakoune-extra-filetypes/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:99:5:
```
   |
99 |     meta.homepage = "https://github.com/kakoune-editor/kakoune-extra-filetypes/";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-registers:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:123:5:
```
    |
123 |     meta.homepage = "https://github.com/Delapouite/kakoune-registers/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:123:5:
```
    |
123 |     meta.homepage = "https://github.com/Delapouite/kakoune-registers/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-state-save:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kakoune-vertical-selection:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:135:5:
```
    |
135 |     meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:135:5:
```
    |
135 |     meta.homepage = "https://github.com/occivink/kakoune-vertical-selection/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.kak-plumb:

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/kakoune/plugins/overrides.nix:77:5:
```
   |
77 |     installPhase = ''
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.openscad-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:147:5:
```
    |
147 |     meta.homepage = "https://github.com/mayjs/openscad.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:147:5:
```
    |
147 |     meta.homepage = "https://github.com/mayjs/openscad.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.prelude-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:171:5:
```
    |
171 |     meta.homepage = "https://github.com/alexherbo2/prelude.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:171:5:
```
    |
171 |     meta.homepage = "https://github.com/alexherbo2/prelude.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.quickscope-kak:

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.replace-mode-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:183:5:
```
    |
183 |     meta.homepage = "https://github.com/alexherbo2/replace-mode.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:183:5:
```
    |
183 |     meta.homepage = "https://github.com/alexherbo2/replace-mode.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.sleuth-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:195:5:
```
    |
195 |     meta.homepage = "https://github.com/alexherbo2/sleuth.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:195:5:
```
    |
195 |     meta.homepage = "https://github.com/alexherbo2/sleuth.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

kakounePlugins.tabs-kak:

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:207:5:
```
    |
207 |     meta.homepage = "https://github.com/enricozb/tabs.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md
Package is missing a license

Near pkgs/applications/editors/kakoune/plugins/generated.nix:207:5:
```
    |
207 |     meta.homepage = "https://github.com/enricozb/tabs.kak/";
    |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md
`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md

spacevim:

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/spacevim/default.nix:27:3:
```
   |
27 |   buildPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/editors/spacevim/default.nix:34:3:
```
   |
34 |   installPhase = ''
   |   ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md
Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/applications/editors/spacevim/default.nix:32:15:
```
   |
32 |   patches = [ ./helptags.patch ];
   |               ^
```
See: https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md
