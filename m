From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tmuxPlugins.dracula: unstable-2021-02-09 -> unstable-02-18
Date: Thu, 18 Feb 2021 23:03:08 +0000
Message-ID: <113656.c781692507@nixpkgs.nixlore.dev>
In-Reply-To: <113656@nixpkgs.nixlore.dev>
References: <113656@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113656#issuecomment-781692507
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113656` at f9abf5de run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tmuxPlugins.dracula <https://gist.github.com/3ee7fccb8bfe7523456b177293168b91>

  3 suggestions:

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
--------

Result of `nixpkgs-review pr 113656` at f9abf5de run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tmuxPlugins.dracula <https://gist.github.com/eff82bae8448dd74ccabb3cc40bba3d7>

  3 suggestions:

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
