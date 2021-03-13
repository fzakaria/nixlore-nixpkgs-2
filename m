From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] x11docker: 6.6.2 -> 6.7.0
Date: Sat, 13 Mar 2021 17:15:00 +0000
Message-ID: <116228.c798649564@nixpkgs.nixlore.dev>
In-Reply-To: <116228@nixpkgs.nixlore.dev>
References: <116228@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116228#issuecomment-798649564
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116228` at b8274705 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- x11docker <https://gist.github.com/89fa4a5337aa86e5e957970470c48ab9>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/applications/virtualization/x11docker/default.nix:26:5:
```
   |
26 |     maintainers = with lib.maintainers; [ ];
   |     ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/applications/virtualization/x11docker/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
