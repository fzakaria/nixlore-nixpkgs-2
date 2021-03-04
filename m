From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jackett: 0.17.606 -> 0.17.617
Date: Thu, 04 Mar 2021 20:28:07 +0000
Message-ID: <115108.c790918106@nixpkgs.nixlore.dev>
In-Reply-To: <115108@nixpkgs.nixlore.dev>
References: <115108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115108#issuecomment-790918106
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115108` at 79021a73 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jackett <https://gist.github.com/3bd3b14549b9c82eb34556d35e5fead1>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/jackett/default.nix:14:3:
```
   |
14 |   installPhase = ''
   |   ^
```
