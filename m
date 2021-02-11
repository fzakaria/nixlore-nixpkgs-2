From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gimpPlugins.fourier: fix loading
Date: Thu, 11 Feb 2021 01:52:01 +0000
Message-ID: <112700.c777157997@nixpkgs.nixlore.dev>
In-Reply-To: <112700@nixpkgs.nixlore.dev>
References: <112700@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112700#issuecomment-777157997
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112700` at 32d3da48 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  4 packages marked as broken and skipped:

- gimpPlugins.exposureBlend
- gimpPlugins.texturize
- glimpsePlugins.exposureBlend
- glimpsePlugins.texturize

  16 packages built:

- gimp-with-plugins
- gimpPlugins.fourier <https://gist.github.com/8d43367da808f58c25ac372bd33c75ec>
- gimpPlugins.gap <https://gist.github.com/b657fca17a8f9abc33e1019abb25a028>
- gimpPlugins.gimplensfun <https://gist.github.com/f79eee1d180bba0c3cf02a761b733092>
- gimpPlugins.lightning <https://gist.github.com/3f920415d8b8264607599bb80fb88a17>
- gimpPlugins.lqrPlugin <https://gist.github.com/a6f44d77f41e3638907571914abf466a>
- gimpPlugins.resynthesizer <https://gist.github.com/60b11e4139b75b5673eefb50a7ec585f>
- gimpPlugins.waveletSharpen <https://gist.github.com/40b05e6c97bb308e73df0eb68474e78a>
- glimpse-with-plugins
- glimpsePlugins.fourier <https://gist.github.com/218c7dbacd3ca823691be7a962a8cb64>
- glimpsePlugins.gap <https://gist.github.com/5cef51fccae2abfea4bb220e6e29d68b>
- glimpsePlugins.gimplensfun <https://gist.github.com/6b14ac9425451fa01209b393f4729014>
- glimpsePlugins.lightning <https://gist.github.com/81530d7542cf21d7296fbf5297b63a25>
- glimpsePlugins.lqrPlugin <https://gist.github.com/3667bccf8f072e6df49d8bd2cb4c0b6a>
- glimpsePlugins.resynthesizer <https://gist.github.com/5178f79387eda26f6438461a3ca6cb02>
- glimpsePlugins.waveletSharpen <https://gist.github.com/eb2e527cf24355170f89733eb86f5c25>

  16 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/graphics/gimp/plugins/default.nix:151:5:
```
    |
151 |     meta.broken = true; # https://github.com/lmanul/gimp-texturize/issues/1
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/graphics/gimp/plugins/default.nix:159:5:
```
    |
159 |     NIX_LDFLAGS = "-lm";
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/graphics/gimp/plugins/default.nix:223:5:
```
    |
223 |     meta.broken = true;
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/applications/graphics/gimp/plugins/default.nix:37:5:
```
   |
37 |     PKG_CONFIG_GIMP_2_0_GIMPDATADIR = "${placeholder "out"}/${gimp.targetDataDir}";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:112:5:
```
    |
112 |     meta = with lib; {
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:151:5:
```
    |
151 |     meta.broken = true; # https://github.com/lmanul/gimp-texturize/issues/1
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:159:5:
```
    |
159 |     NIX_LDFLAGS = "-lm";
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:209:7:
```
    |
209 |       maintainers = [ ];
    |       ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:223:5:
```
    |
223 |     meta.broken = true;
    |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:37:5:
```
   |
37 |     PKG_CONFIG_GIMP_2_0_GIMPDATADIR = "${placeholder "out"}/${gimp.targetDataDir}";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:75:5:
```
   |
75 |     meta = with lib; {
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:150:5:
```
    |
150 |     installPhase = "installPlugin src/texturize";
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:164:5:
```
    |
164 |     installPhase = "installPlugin src/wavelet-sharpen"; # TODO translations are not copied .. How to do this on nix?
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:199:5:
```
    |
199 |     installPhase = "
    |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/gimp/plugins/default.nix:57:5:
```
   |
57 |     installPhase = "installScripts ${src}";
   |     ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/gimp/plugins/default.nix:80:7:
```
   |
80 |       license = with licenses; [ gpl3 free ];
   |       ^
```
