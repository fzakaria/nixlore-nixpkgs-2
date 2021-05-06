From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openapi-generator-cli: 5.0.0 -> 5.1.0
Date: Thu, 06 May 2021 11:18:17 +0000
Message-ID: <121900.c833443883@nixpkgs.nixlore.dev>
In-Reply-To: <121900@nixpkgs.nixlore.dev>
References: <121900@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121900#issuecomment-833443883
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121900` at 89fffee7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- openapi-generator-cli

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/networking/openapi-generator-cli/default.nix:20:3:
```
   |
20 |   installPhase = ''
   |   ^
```
