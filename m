From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] onlyoffice-bin: init at 6.1.0
Date: Sun, 14 Mar 2021 19:43:06 +0000
Message-ID: <116343.c798967379@nixpkgs.nixlore.dev>
In-Reply-To: <116343@nixpkgs.nixlore.dev>
References: <116343@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116343#issuecomment-798967379
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116343` at d1a89515 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- onlyoffice-bin <https://gist.github.com/1a77c64d7aaf4105289d8eb26ff1a0b9>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/onlyoffice-bin/default.nix:128:3:
```
    |
128 |   installPhase = ''
    |   ^
```
--------

Result of `nixpkgs-review pr 116343` at d1a89515 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- onlyoffice-bin <https://gist.github.com/f57d62e23c889049840dadba3826419c>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/office/onlyoffice-bin/default.nix:128:3:
```
    |
128 |   installPhase = ''
    |   ^
```
