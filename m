From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] replace-secret: deprecate phases
Date: Tue, 17 Aug 2021 00:15:55 +0000
Message-ID: <134356.c899899969@nixpkgs.nixlore.dev>
In-Reply-To: <134356@nixpkgs.nixlore.dev>
References: <134356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134356#issuecomment-899899969
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134356` at 5242600d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- replace-secret

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/build-support/replace-secret/replace-secret.nix:7:3:
```
  |
7 |   installPhase = ''
  |   ^
```
--------

Result of `nixpkgs-review pr 134356` at 5242600d run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- replace-secret
