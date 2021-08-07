From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Gitstatus
Date: Sat, 07 Aug 2021 10:36:42 +0000
Message-ID: <132991.c894637161@nixpkgs.nixlore.dev>
In-Reply-To: <132991@nixpkgs.nixlore.dev>
References: <132991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132991#issuecomment-894637161
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132991` at e4cbde69 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- gitstatus
- zsh-powerlevel10k

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/version-management/git-and-tools/gitstatus/default.nix:22:3:
```
   |
22 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 132991` at e4cbde69 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zsh-powerlevel10k
