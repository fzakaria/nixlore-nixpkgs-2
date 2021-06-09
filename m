From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ammonite: 2.3.8 -> 2.4.0
Date: Wed, 09 Jun 2021 06:00:56 +0000
Message-ID: <126293.c857404070@nixpkgs.nixlore.dev>
In-Reply-To: <126293@nixpkgs.nixlore.dev>
References: <126293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126293#issuecomment-857404070
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 126293` at 5111b17f run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ammonite (ammonite_2_13)
- ammonite_2_12

--------

Result of `nixpkgs-review pr 126293` at 5111b17f run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- ammonite (ammonite_2_13)
- ammonite_2_12

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/ammonite/default.nix:22:7:
```
   |
22 |       installPhase = ''
   |       ^
```
