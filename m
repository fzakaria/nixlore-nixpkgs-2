From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] drawio: 14.1.5 -> 14.4.3
Date: Thu, 25 Feb 2021 06:00:08 +0000
Message-ID: <114317.c785636112@nixpkgs.nixlore.dev>
In-Reply-To: <114317@nixpkgs.nixlore.dev>
References: <114317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114317#issuecomment-785636112
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114317` at 3d0fe66e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- drawio <https://gist.github.com/49eb619fb0bab9b375ac5b47c69f1c83>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/graphics/drawio/default.nix:67:3:
```
   |
67 |   installPhase = ''
   |   ^
```
