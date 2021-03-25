From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] swagger-codegen: 2.3.1 -> 2.4.19 (fix for CVE-2021-21363)
Date: Thu, 25 Mar 2021 01:28:09 +0000
Message-ID: <117540.c806291512@nixpkgs.nixlore.dev>
In-Reply-To: <117540@nixpkgs.nixlore.dev>
References: <117540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117540#issuecomment-806291512
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117540` at 7dcd4a49 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- swagger-codegen

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/swagger-codegen/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
