From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.21.2.3943-a91458577 -> 1.21.3.4014-58bd20c02
Date: Sun, 07 Feb 2021 19:02:15 +0000
Message-ID: <112320.c774735593@nixpkgs.nixlore.dev>
In-Reply-To: <112320@nixpkgs.nixlore.dev>
References: <112320@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112320#issuecomment-774735593
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 112320` at 84cc35e4 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- plexRaw <https://gist.github.com/3d03eab2ab0a93c4ff3c07725ce30bd6>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/plex/raw.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
