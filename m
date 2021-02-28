From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dbeaver: 7.3.5 -> 21.0.0
Date: Sun, 28 Feb 2021 22:20:48 +0000
Message-ID: <114693.c787534243@nixpkgs.nixlore.dev>
In-Reply-To: <114693@nixpkgs.nixlore.dev>
References: <114693@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114693#issuecomment-787534243
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114693` at fe2de715 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dbeaver <https://gist.github.com/7ec26437c2619590a191b343678fab94>

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`buildPhase` should probably contain `runHook preBuild` and `runHook postBuild`.

Near pkgs/applications/misc/dbeaver/default.nix:82:3:
```
   |
82 |   buildPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/misc/dbeaver/default.nix:86:3:
```
   |
86 |   installPhase =
   |   ^
```
