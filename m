From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] tmuxPlugins.extrakto: init at unstable-2021-02-17
Date: Fri, 19 Feb 2021 21:23:42 +0000
Message-ID: <113726.c782363033@nixpkgs.nixlore.dev>
In-Reply-To: <113726@nixpkgs.nixlore.dev>
References: <113726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113726#issuecomment-782363033
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113726` at 37d04be3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tmuxPlugins.extrakto <https://gist.github.com/9bfc8891c955f1b4b20da3a78533b637>

  5 suggestions:

- warning: license-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/license-missing.md>

Package is missing a license

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/misc/tmux-plugins/default.nix:34:14:
```
   |
34 |       inherit pluginName unpackPhase configurePhase buildPhase addonInfo preInstall postInstall;
   |              ^
```
- warning: unused-argument

Unused argument: `src`.
Near pkgs/misc/tmux-plugins/default.nix:20:5:
```
   |
20 |     src,
   |     ^
```
