From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 12.0.2 -> 12.0.3
Date: Wed, 17 Feb 2021 02:21:47 +0000
Message-ID: <113357.c780250795@nixpkgs.nixlore.dev>
In-Reply-To: <113357@nixpkgs.nixlore.dev>
References: <113357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113357#issuecomment-780250795
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113357` at d1efce55 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- keycloak <https://gist.github.com/d0049c58552176652c509e1c9c83b540>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/keycloak/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
