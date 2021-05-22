From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molot-lite: use fork with bugfix and extra features.
Date: Sat, 22 May 2021 01:53:02 +0000
Message-ID: <123950.c846331157@nixpkgs.nixlore.dev>
In-Reply-To: <123950@nixpkgs.nixlore.dev>
References: <123950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123950#issuecomment-846331157
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123950` at 6e8bbb93 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- molot-lite

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/audio/molot-lite/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
