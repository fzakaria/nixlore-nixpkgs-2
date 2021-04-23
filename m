From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-04-06T23-11-00Z -> 2021-04-22T15-44-28Z
Date: Fri, 23 Apr 2021 19:03:44 +0000
Message-ID: <120437.c825860322@nixpkgs.nixlore.dev>
In-Reply-To: <120437@nixpkgs.nixlore.dev>
References: <120437@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120437#issuecomment-825860322
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120437` at 768a9403 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 120437` at 768a9403 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
