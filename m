From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_oh-my-zsh:_2021-02-09_=E2=86=92_2021-02-21?=
Date: Mon, 22 Feb 2021 01:15:52 +0000
Message-ID: <113956.c782976468@nixpkgs.nixlore.dev>
In-Reply-To: <113956@nixpkgs.nixlore.dev>
References: <113956@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113956#issuecomment-782976468
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113956` at 2084f0e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/3d8085bc50a8142f2ef7939a330acbea>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/oh-my-zsh/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113956` at 2084f0e0 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/f79b82d81019d9edce699242563098dd>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/oh-my-zsh/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
