From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: 2.35.0 -> 2.36.0
Date: Tue, 16 Feb 2021 07:13:47 +0000
Message-ID: <113268.c779637874@nixpkgs.nixlore.dev>
In-Reply-To: <113268@nixpkgs.nixlore.dev>
References: <113268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113268#issuecomment-779637874
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113268` at c3c31582 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- i2pd <https://gist.github.com/b4ae4807b0d98d993701b3a562a286e4>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/i2pd/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
