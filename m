From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetty: 9.4.36.v20210114 -> 9.4.37.v20210219
Date: Wed, 24 Feb 2021 03:02:32 +0000
Message-ID: <114202.c784714178@nixpkgs.nixlore.dev>
In-Reply-To: <114202@nixpkgs.nixlore.dev>
References: <114202@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114202#issuecomment-784714178
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114202` at 9c04b881 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- jetty <https://gist.github.com/f0765cac9d49e417abf339f4ce04fcb9>

  2 suggestions:

- warning: maintainers-missing <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/maintainers-missing.md>

Package does not have a maintainer. Consider adding yourself?

Near pkgs/servers/http/jetty/default.nix:18:3:
```
   |
18 |   meta = {
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/servers/http/jetty/default.nix:13:3:
```
   |
13 |   installPhase = ''
   |   ^
```
