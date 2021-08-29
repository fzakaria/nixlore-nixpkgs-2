From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] swagger-codegen3: 3.0.25 -> 3.0.26
Date: Sun, 29 Aug 2021 05:07:11 +0000
Message-ID: <135971.c907730326@nixpkgs.nixlore.dev>
In-Reply-To: <135971@nixpkgs.nixlore.dev>
References: <135971@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135971#issuecomment-907730326
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135971` at 01ef15e5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- swagger-codegen3

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/swagger-codegen3/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
