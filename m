From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fishPlugins.done: 1.16.3 -> 1.16.5
Date: Mon, 04 Oct 2021 20:02:59 +0000
Message-ID: <140517.c933811697@nixpkgs.nixlore.dev>
In-Reply-To: <140517@nixpkgs.nixlore.dev>
References: <140517@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140517#issuecomment-933811697
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 140517` at 50c8c208 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
