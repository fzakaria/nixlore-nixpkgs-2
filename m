From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Tue, 30 Mar 2021 21:02:35 +0000
Message-ID: <118109.c810575670@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-810575670
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118109` at 59c5e6a3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  20 packages built successfully:

- kakounePlugins.auto-pairs-kak
- kakounePlugins.fzf-kak
- kakounePlugins.kak-tree
- kakounePlugins.kakboard
- kakounePlugins.kakoune-colors
- kakounePlugins.kakoune-find
- kakounePlugins.kakoune-gdb
- kakounePlugins.kakoune-palette
- kakounePlugins.kakoune-phantom-selection
- kakounePlugins.kakoune-snippets
- kakounePlugins.kakoune-sudo-write
- kakounePlugins.kakoune-surround
- kakounePlugins.kakoune-text-objects
- kakounePlugins.kakoune-wiki
- kakounePlugins.kaktree
- kakounePlugins.luar
- kakounePlugins.plug-kak
- kakounePlugins.smarttab-kak
- kakounePlugins.snippets-kak
- spacevim

  38 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:64:5:
```
   |
64 |     meta.homepage = "https://github.com/ul/kak-tree/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:184:5:
```
    |
184 |     meta.homepage = "https://github.com/occivink/kakoune-phantom-selection/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:340:5:
```
    |
340 |     meta.homepage = "https://github.com/andreyorst/plug.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:400:5:
```
    |
400 |     meta.homepage = "https://github.com/andreyorst/smarttab.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:172:5:
```
    |
172 |     meta.homepage = "https://github.com/Delapouite/kakoune-palette/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:27:5:
```
   |
27 |     meta.homepage = "https://github.com/alexherbo2/auto-pairs.kak/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:76:5:
```
   |
76 |     meta.homepage = "https://github.com/lePerdu/kakboard/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:256:5:
```
    |
256 |     meta.homepage = "https://github.com/Delapouite/kakoune-text-objects/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:112:5:
```
    |
112 |     meta.homepage = "https://github.com/Delapouite/kakoune-colors/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:220:5:
```
    |
220 |     meta.homepage = "https://github.com/occivink/kakoune-snippets/";
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:244:5:
```
    |
244 |     meta.homepage = "https://github.com/h-youhei/kakoune-surround/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:112:5:
```
    |
112 |     meta.homepage = "https://github.com/Delapouite/kakoune-colors/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:160:5:
```
    |
160 |     meta.homepage = "https://github.com/occivink/kakoune-gdb/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:232:5:
```
    |
232 |     meta.homepage = "https://github.com/occivink/kakoune-sudo-write/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:148:5:
```
    |
148 |     meta.homepage = "https://github.com/occivink/kakoune-find/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:292:5:
```
    |
292 |     meta.homepage = "https://github.com/andreyorst/kaktree/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:256:5:
```
    |
256 |     meta.homepage = "https://github.com/Delapouite/kakoune-text-objects/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:340:5:
```
    |
340 |     meta.homepage = "https://github.com/andreyorst/plug.kak/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:412:5:
```
    |
412 |     meta.homepage = "https://github.com/alexherbo2/snippets.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:232:5:
```
    |
232 |     meta.homepage = "https://github.com/occivink/kakoune-sudo-write/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:280:5:
```
    |
280 |     meta.homepage = "https://github.com/TeddyDD/kakoune-wiki/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:304:5:
```
    |
304 |     meta.homepage = "https://github.com/gustavo-hms/luar/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:172:5:
```
    |
172 |     meta.homepage = "https://github.com/Delapouite/kakoune-palette/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:64:5:
```
   |
64 |     meta.homepage = "https://github.com/ul/kak-tree/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:304:5:
```
    |
304 |     meta.homepage = "https://github.com/gustavo-hms/luar/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:400:5:
```
    |
400 |     meta.homepage = "https://github.com/andreyorst/smarttab.kak/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:184:5:
```
    |
184 |     meta.homepage = "https://github.com/occivink/kakoune-phantom-selection/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:148:5:
```
    |
148 |     meta.homepage = "https://github.com/occivink/kakoune-find/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:412:5:
```
    |
412 |     meta.homepage = "https://github.com/alexherbo2/snippets.kak/";
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:160:5:
```
    |
160 |     meta.homepage = "https://github.com/occivink/kakoune-gdb/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:292:5:
```
    |
292 |     meta.homepage = "https://github.com/andreyorst/kaktree/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:220:5:
```
    |
220 |     meta.homepage = "https://github.com/occivink/kakoune-snippets/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:244:5:
```
    |
244 |     meta.homepage = "https://github.com/h-youhei/kakoune-surround/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:76:5:
```
   |
76 |     meta.homepage = "https://github.com/lePerdu/kakboard/";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:280:5:
```
    |
280 |     meta.homepage = "https://github.com/TeddyDD/kakoune-wiki/";
    |     ^
```
