From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] diylc: 4.15.1 -> 4.17.0
Date: Wed, 24 Feb 2021 18:47:19 +0000
Message-ID: <114260.c785293385@nixpkgs.nixlore.dev>
In-Reply-To: <114260@nixpkgs.nixlore.dev>
References: <114260@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114260#issuecomment-785293385
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114260` at c14c1333 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- diylc <https://gist.github.com/973902349c3046fe14df4a2c5fb1ebaf>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/science/electronics/diylc/default.nix:41:3:
```
   |
41 |   installPhase = ''
   |   ^
```
