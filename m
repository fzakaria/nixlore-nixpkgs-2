From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] trealla: init at 1.7.65
Date: Mon, 08 Mar 2021 05:26:57 +0000
Message-ID: <115380.c792473900@nixpkgs.nixlore.dev>
In-Reply-To: <115380@nixpkgs.nixlore.dev>
References: <115380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115380#issuecomment-792473900
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115380` at 70e3483d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- trealla <https://gist.github.com/efc01ac8624f5c4c00e1ed3ac432ab61>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/trealla/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 115380` at 70e3483d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- trealla <https://gist.github.com/8b0f382dacaeea4ebbab434ab1b8b344>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/interpreters/trealla/default.nix:24:3:
```
   |
24 |   installPhase = ''
   |   ^
```
