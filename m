From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] filebot: fix hash
Date: Wed, 24 Feb 2021 02:38:36 +0000
Message-ID: <114200.c784705813@nixpkgs.nixlore.dev>
In-Reply-To: <114200@nixpkgs.nixlore.dev>
References: <114200@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114200#issuecomment-784705813
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114200` at 49a73a7d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- filebot <https://gist.github.com/17692b8a627a9c4fb66228afce1a174d>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/filebot/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 114200` at 49a73a7d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- filebot <https://gist.github.com/157fd02368b771f1c2c70685d5f671b1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/video/filebot/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
