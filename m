From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nx2elf: init at unstable-2020-05-26
Date: Thu, 15 Apr 2021 02:52:17 +0000
Message-ID: <119493.c820018932@nixpkgs.nixlore.dev>
In-Reply-To: <119493@nixpkgs.nixlore.dev>
References: <119493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119493#issuecomment-820018932
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119493` at b8f93bd9 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nx2elf

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/compression/nx2elf/default.nix:25:3:
```
   |
25 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 119493` at b8f93bd9 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- nx2elf <https://gist.github.com/5bc1cb3b1ce038b068acf554e04b77bc>

Note that build failures [may predate](https://github.com/nix-community/hydra-check) this PR, and could be nondeterministic or hardware dependent.
Please exercise your independent judgement.
