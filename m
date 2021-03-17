From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.36.0 -> 2.37.0
Date: Wed, 17 Mar 2021 13:48:50 +0000
Message-ID: <116623.c801095257@nixpkgs.nixlore.dev>
In-Reply-To: <116623@nixpkgs.nixlore.dev>
References: <116623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116623#issuecomment-801095257
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116623` at 7e0dcf05 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- i2pd <https://gist.github.com/4968c42e4f6699c6066bb8d65e87ff47>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/i2pd/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
