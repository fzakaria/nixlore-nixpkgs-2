From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud: 21.0.0 -> 21.0.1
Date: Fri, 09 Apr 2021 07:49:39 +0000
Message-ID: <118882.c816489911@nixpkgs.nixlore.dev>
In-Reply-To: <118882@nixpkgs.nixlore.dev>
References: <118882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118882#issuecomment-816489911
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118882` at c3367cc4 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nextcloud21

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/nextcloud/default.nix:18:5:
```
   |
18 |     installPhase = ''
   |     ^
```
--------

Result of `nixpkgs-review pr 118882` at c3367cc4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- nextcloud21

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/nextcloud/default.nix:18:5:
```
   |
18 |     installPhase = ''
   |     ^
```
