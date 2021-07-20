From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kpcli: deprecate phases
Date: Tue, 20 Jul 2021 12:03:45 +0000
Message-ID: <130766.c883337371@nixpkgs.nixlore.dev>
In-Reply-To: <130766@nixpkgs.nixlore.dev>
References: <130766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130766#issuecomment-883337371
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 130766` at ee0e085a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kpcli

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/security/kpcli/default.nix:17:3:
```
   |
17 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 130766` at ee0e085a run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- kpcli
