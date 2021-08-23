From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 15.0.1 -> 15.0.2
Date: Mon, 23 Aug 2021 18:29:33 +0000
Message-ID: <135181.c904010919@nixpkgs.nixlore.dev>
In-Reply-To: <135181@nixpkgs.nixlore.dev>
References: <135181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135181#issuecomment-904010919
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 135181` at 1aa8a9fe run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 135181` at 1aa8a9fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- keycloak
- nixos-install-tools
