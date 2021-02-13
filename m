From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plex: 1.21.3.4014-58bd20c02 -> 1.21.3.4021-5a0a3e4b2
Date: Sat, 13 Feb 2021 16:27:24 +0000
Message-ID: <113012.c778641196@nixpkgs.nixlore.dev>
In-Reply-To: <113012@nixpkgs.nixlore.dev>
References: <113012@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113012#issuecomment-778641196
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113012` at 58110d04 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- plexRaw <https://gist.github.com/320e6aded1ebb964c2c82dcffe21a918>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/plex/raw.nix:37:3:
```
   |
37 |   installPhase = ''
   |   ^
```
