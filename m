From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kakounePlugins: add pandoc.kak and update
Date: Fri, 16 Apr 2021 21:21:17 +0000
Message-ID: <119649.c821570489@nixpkgs.nixlore.dev>
In-Reply-To: <119649@nixpkgs.nixlore.dev>
References: <119649@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119649#issuecomment-821570489
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119649` at 8416de54 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages built successfully:

- kakounePlugins.auto-pairs-kak
- kakounePlugins.fzf-kak
- kakounePlugins.kakoune-buffers
- kakounePlugins.pandoc-kak
- kakounePlugins.powerline-kak
- kakounePlugins.tabs-kak

  10 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:30:5:
```
   |
30 |     buildPhase = ":";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:219:5:
```
    |
219 |     meta.homepage = "https://github.com/enricozb/tabs.kak/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:159:5:
```
    |
159 |     meta.homepage = "https://github.com/basbebe/pandoc.kak/";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/editors/kakoune/plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/Delapouite/kakoune-buffers/";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:219:5:
```
    |
219 |     meta.homepage = "https://github.com/enricozb/tabs.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:159:5:
```
    |
159 |     meta.homepage = "https://github.com/basbebe/pandoc.kak/";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/editors/kakoune/plugins/generated.nix:75:5:
```
   |
75 |     meta.homepage = "https://github.com/Delapouite/kakoune-buffers/";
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
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/applications/editors/kakoune/plugins/build-kakoune-plugin.nix:31:5:
```
   |
31 |     configurePhase = ":";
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
