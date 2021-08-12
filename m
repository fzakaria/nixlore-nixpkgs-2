From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gimp-plugins: deprecate phases
Date: Thu, 12 Aug 2021 20:15:13 +0000
Message-ID: <133507.c897938086@nixpkgs.nixlore.dev>
In-Reply-To: <133507@nixpkgs.nixlore.dev>
References: <133507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133507#issuecomment-897938086
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133507` at 4749f482 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  6 packages failed to build:

- gimp-with-plugins <https://gist.github.com/e6eda4288fee1d62661be9f80c69c9eb>
- gimpPlugins.exposureBlend <https://gist.github.com/1aa4cd0803e02479d63ddd2480a3905a>
- gimpPlugins.lightning <https://gist.github.com/9fcc86ff0b77307ff8be942e3345f6f4>
- glimpse-with-plugins <https://gist.github.com/974277ca4809d80d8de428d3f690f88d>
- glimpsePlugins.exposureBlend <https://gist.github.com/57a8dcfa5c9f6e64c2ec54c0d5b12afd>
- glimpsePlugins.lightning <https://gist.github.com/88e35b56d0bdb1ae8446680ae16116d3>

  5 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:37:5:
```
   |
37 |     PKG_CONFIG_GIMP_2_0_GIMPDATADIR = "${placeholder "out"}/${gimp.targetDataDir}";
   |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/graphics/gimp/plugins/default.nix:250:5:
```
    |
250 |     meta.broken = true;
    |     ^
```
- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license.

Near pkgs/applications/graphics/gimp/plugins/default.nix:37:5:
```
   |
37 |     PKG_CONFIG_GIMP_2_0_GIMPDATADIR = "${placeholder "out"}/${gimp.targetDataDir}";
   |     ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/graphics/gimp/plugins/default.nix:250:5:
```
    |
250 |     meta.broken = true;
    |     ^
```
- warning: unused-argument

Unused argument: `config`.
Near pkgs/applications/graphics/gimp/plugins/default.nix:5:3:
```
  |
5 | { config, lib, pkgs }:
  |   ^
```
Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement. Does something look off? Please file an [issue](https://github.com/rmcgibbo/r-rmcgibbo/issues) or reach out on IRC.
