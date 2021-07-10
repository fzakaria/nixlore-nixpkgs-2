From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Sat, 10 Jul 2021 03:34:37 +0000
Message-ID: <129811.c877555154@nixpkgs.nixlore.dev>
In-Reply-To: <129811@nixpkgs.nixlore.dev>
References: <129811@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129811#issuecomment-877555154
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129811` at 9ee9cd1e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetty

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/jetty/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 129811` at 9ee9cd1e run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jetty

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/jetty/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
