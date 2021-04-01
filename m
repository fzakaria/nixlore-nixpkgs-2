From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] quich: init at 3.1.0
Date: Thu, 01 Apr 2021 22:34:29 +0000
Message-ID: <118286.c812213007@nixpkgs.nixlore.dev>
In-Reply-To: <118286@nixpkgs.nixlore.dev>
References: <118286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118286#issuecomment-812213007
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118286` at 217fedd7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quich

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/quich/default.nix:16:3:
```
   |
16 |   installPhase = "
   |   ^
```
--------

Result of `nixpkgs-review pr 118286` at b6688825 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- quich
