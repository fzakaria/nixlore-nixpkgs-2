From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] haxe: add 4.1 and 4.0 compiler versions
Date: Tue, 30 Mar 2021 23:10:55 +0000
Message-ID: <118112.c810637180@nixpkgs.nixlore.dev>
In-Reply-To: <118112@nixpkgs.nixlore.dev>
References: <118112@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118112#issuecomment-810637180
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118112` at 108cd8e8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- haxe_4_0
- haxe_4_1

--------

Result of `nixpkgs-review pr 118112` at 108cd8e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- haxe_4_0
- haxe_4_1

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/haxe/default.nix:63:7:
```
   |
63 |       installPhase = ''
   |       ^
```
