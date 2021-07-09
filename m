From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] tabnine: 3.3.115 -> 3.5.15
Date: Fri, 09 Jul 2021 18:35:39 +0000
Message-ID: <129777.c877380576@nixpkgs.nixlore.dev>
In-Reply-To: <129777@nixpkgs.nixlore.dev>
References: <129777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129777#issuecomment-877380576
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 129777` at c4212c8b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- tabnine
- vimPlugins.compe-tabnine
- vimPlugins.completion-tabnine

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/tabnine/default.nix:33:3:
```
   |
33 |   installPhase = ''
   |   ^
```
