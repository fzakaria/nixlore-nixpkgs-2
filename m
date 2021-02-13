From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] i2pd: enable on all unix platforms, enable parallel build
Date: Sat, 13 Feb 2021 17:57:39 +0000
Message-ID: <113020.c778653796@nixpkgs.nixlore.dev>
In-Reply-To: <113020@nixpkgs.nixlore.dev>
References: <113020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113020#issuecomment-778653796
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113020` at 4ba0b201 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- i2pd <https://gist.github.com/0d72085e1f8d04980b808ed911c23352>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/i2pd/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
