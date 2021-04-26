From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zerotierone: 1.6.4 -> 1.6.5
Date: Mon, 26 Apr 2021 11:55:54 +0000
Message-ID: <120722.c826775619@nixpkgs.nixlore.dev>
In-Reply-To: <120722@nixpkgs.nixlore.dev>
References: <120722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120722#issuecomment-826775619
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120722` at d4251a8c run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zerotierone

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/networking/zerotierone/default.nix:32:3:
```
   |
32 |   checkPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/zerotierone/default.nix:36:3:
```
   |
36 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120722` at d4251a8c run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- zerotierone
