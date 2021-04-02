From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bitwig-studio: fix hash
Date: Fri, 02 Apr 2021 22:20:26 +0000
Message-ID: <118366.c812738547@nixpkgs.nixlore.dev>
In-Reply-To: <118366@nixpkgs.nixlore.dev>
References: <118366@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118366#issuecomment-812738547
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118366` at ec07a395 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- bitwig-studio (bitwig-studio3)

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/bitwig-studio/bitwig-studio3.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
