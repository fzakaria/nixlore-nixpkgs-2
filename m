From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ccloud-cli: v0.202.0 -> v1.25.0
Date: Fri, 19 Mar 2021 22:18:16 +0000
Message-ID: <116970.c803166209@nixpkgs.nixlore.dev>
In-Reply-To: <116970@nixpkgs.nixlore.dev>
References: <116970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116970#issuecomment-803166209
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116970` at c202d014 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ccloud-cli <https://gist.github.com/3dbbe36c37dde31d71b96d24947e102a>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ccloud-cli/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 116970` at c202d014 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ccloud-cli <https://gist.github.com/9c016e6e9ee6d6b0b340fe2a3d40abe6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ccloud-cli/default.nix:19:3:
```
   |
19 |   installPhase = ''
   |   ^
```
