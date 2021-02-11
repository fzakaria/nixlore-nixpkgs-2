From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] iconpack-obsidian: 4.14 -> 4.15
Date: Thu, 11 Feb 2021 19:37:10 +0000
Message-ID: <112806.c777739463@nixpkgs.nixlore.dev>
In-Reply-To: <112806@nixpkgs.nixlore.dev>
References: <112806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112806#issuecomment-777739463
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112806` at 223060fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- iconpack-obsidian <https://gist.github.com/8114db4d20a236e087fbe963e37b33b1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/data/icons/iconpack-obsidian/default.nix:21:3:
```
   |
21 |   installPhase = ''
   |   ^
```
