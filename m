From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_oh-my-zsh:_2021-02-21_=E2=86=92_2021-03-01?=
Date: Tue, 02 Mar 2021 16:15:44 +0000
Message-ID: <114862.c789025358@nixpkgs.nixlore.dev>
In-Reply-To: <114862@nixpkgs.nixlore.dev>
References: <114862@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114862#issuecomment-789025358
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114862` at 61ac031f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/68cc954ea0400b6ba962fda6cf6adbc8>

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

Result of `nixpkgs-review pr 114862` at 61ac031f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- oh-my-zsh <https://gist.github.com/e38c8c262480697ed4bf994c36215b5d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/zsh/oh-my-zsh/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
