From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] num-utils: init at 0.5
Date: Thu, 01 Apr 2021 00:47:58 +0000
Message-ID: <118185.c811559589@nixpkgs.nixlore.dev>
In-Reply-To: <118185@nixpkgs.nixlore.dev>
References: <118185@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118185#issuecomment-811559589
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118185` at 751bd8ef run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- num-utils

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/text/num-utils/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 118185` at 751bd8ef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- num-utils
