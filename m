From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tridactyl-native: 1.20.4 -> 1.21.0
Date: Mon, 01 Mar 2021 04:10:29 +0000
Message-ID: <114720.c787621973@nixpkgs.nixlore.dev>
In-Reply-To: <114720@nixpkgs.nixlore.dev>
References: <114720@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114720#issuecomment-787621973
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114720` at 10dac7ca run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- tridactyl-native <https://gist.github.com/5c85ba6b5a6fd2fd320c75ad1bb0c1b4>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/tools/networking/tridactyl-native/default.nix:24:3:
```
   |
24 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/tridactyl-native/default.nix:28:3:
```
   |
28 |   installPhase = ''
   |   ^
```
