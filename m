From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 15.0.0 -> 15.0.1
Date: Sun, 08 Aug 2021 16:58:14 +0000
Message-ID: <133153.c894825440@nixpkgs.nixlore.dev>
In-Reply-To: <133153@nixpkgs.nixlore.dev>
References: <133153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133153#issuecomment-894825440
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133153` at 765d5c71 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- keycloak
- nixos-install-tools

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/keycloak/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 133153` at 765d5c71 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- keycloak
- nixos-install-tools
