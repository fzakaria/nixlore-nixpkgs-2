From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.41.v20210516 -> 9.4.43.v20210629
Date: Sun, 01 Aug 2021 15:03:52 +0000
Message-ID: <132287.c890535799@nixpkgs.nixlore.dev>
In-Reply-To: <132287@nixpkgs.nixlore.dev>
References: <132287@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/132287#issuecomment-890535799
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 132287` at 28340fc2 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 132287` at 28340fc2 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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
