From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.21.3.4021-5a0a3e4b2 -> 1.21.3.4046-3c1c83ba4
Date: Wed, 17 Feb 2021 18:51:27 +0000
Message-ID: <113480.c780772571@nixpkgs.nixlore.dev>
In-Reply-To: <113480@nixpkgs.nixlore.dev>
References: <113480@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113480#issuecomment-780772571
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113480` at ea33f246 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- plexRaw <https://gist.github.com/39f2b06d6432170629b0f7f810e539ab>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/plex/raw.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 113480` at ea33f246 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- plexRaw <https://gist.github.com/dabf94c6f79313c20c052c940320dbdb>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/plex/raw.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
