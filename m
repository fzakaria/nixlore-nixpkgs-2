From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] etcher: 1.5.86 -> 1.5.117
Date: Fri, 23 Apr 2021 12:51:17 +0000
Message-ID: <120334.c825636490@nixpkgs.nixlore.dev>
In-Reply-To: <120334@nixpkgs.nixlore.dev>
References: <120334@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120334#issuecomment-825636490
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120334` at 2a619871 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- etcher

  2 suggestions:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/misc/etcher/default.nix:47:3:
```
   |
47 |   patchPhase = ''
   |   ^
```
- warning: unused-argument

Unused argument: `polkit`.
Near pkgs/tools/misc/etcher/default.nix:5:3:
```
  |
5 | , polkit
  |   ^
```
