From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] keycloak: 12.0.3 -> 12.0.4
Date: Wed, 03 Mar 2021 02:39:53 +0000
Message-ID: <114924.c789382674@nixpkgs.nixlore.dev>
In-Reply-To: <114924@nixpkgs.nixlore.dev>
References: <114924@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114924#issuecomment-789382674
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114924` at e1bd6763 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- keycloak <https://gist.github.com/0272af8e5c8db519e907bf260ecbf3ca>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/keycloak/default.nix:30:3:
```
   |
30 |   installPhase = ''
   |   ^
```
