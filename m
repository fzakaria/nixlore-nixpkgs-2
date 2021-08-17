From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] powershell: 7.1.3 -> 7.1.4
Date: Tue, 17 Aug 2021 18:42:23 +0000
Message-ID: <134451.c900542655@nixpkgs.nixlore.dev>
In-Reply-To: <134451@nixpkgs.nixlore.dev>
References: <134451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134451#issuecomment-900542655
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134451` at 7799b4f2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- powershell

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/shells/powershell/default.nix:33:3:
```
   |
33 |   installPhase =
   |   ^
```
--------

Result of `nixpkgs-review pr 134451` at 7799b4f2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- powershell
