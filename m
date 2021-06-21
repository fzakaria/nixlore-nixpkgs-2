From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-21.05] keycloak: 13.0.1 -> 14.0.0
Date: Mon, 21 Jun 2021 12:20:29 +0000
Message-ID: <127652.c864988798@nixpkgs.nixlore.dev>
In-Reply-To: <127652@nixpkgs.nixlore.dev>
References: <127652@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127652#issuecomment-864988798
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127652` at 18420240 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 127652` at 18420240 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- keycloak
- nixos-install-tools
