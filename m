From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rosegarden: 20.06 -> 20.12
Date: Tue, 09 Mar 2021 14:40:24 +0000
Message-ID: <115527.c793984514@nixpkgs.nixlore.dev>
In-Reply-To: <115527@nixpkgs.nixlore.dev>
References: <115527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115527#issuecomment-793984514
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115527` at 2e1c3610 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- rosegarden <https://gist.github.com/d5d88e7ca6b8f17e8cd1fb7fefaa2d6b>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/applications/audio/rosegarden/default.nix:14:3:
```
   |
14 |   patchPhase = ''
   |   ^
```
