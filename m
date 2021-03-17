From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sjasmplus: init at 1.18.2
Date: Wed, 17 Mar 2021 21:05:07 +0000
Message-ID: <116671.c801442299@nixpkgs.nixlore.dev>
In-Reply-To: <116671@nixpkgs.nixlore.dev>
References: <116671@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116671#issuecomment-801442299
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116671` at 2f0071e6 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sjasmplus <https://gist.github.com/c66f6e5097f35a778de95e5119763f10>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/sjasmplus/default.nix:14:3:
```
   |
14 |   installPhase = "install -D sjasmplus $out/bin/sjasmplus";
   |   ^
```
--------

Result of `nixpkgs-review pr 116671` at 2f0071e6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- sjasmplus <https://gist.github.com/af367e148bd113a300c399e7e126454e>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/compilers/sjasmplus/default.nix:14:3:
```
   |
14 |   installPhase = "install -D sjasmplus $out/bin/sjasmplus";
   |   ^
```
