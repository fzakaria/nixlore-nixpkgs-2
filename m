From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.done: 1.16.1 -> 1.16.3
Date: Mon, 12 Jul 2021 18:06:02 +0000
Message-ID: <130032.c878483914@nixpkgs.nixlore.dev>
In-Reply-To: <130032@nixpkgs.nixlore.dev>
References: <130032@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130032#issuecomment-878483914
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130032` at 62cc156d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- fishPlugins.done

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`configurePhase` should probably contain `runHook preConfigure` and `runHook postConfigure`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:37:10:
```
   |
37 |   inherit unpackPhase configurePhase buildPhase;
   |          ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:69:3:
```
   |
69 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/shells/fish/plugins/build-fish-plugin.nix:37:10:
```
   |
37 |   inherit unpackPhase configurePhase buildPhase;
   |          ^
```
