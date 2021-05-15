From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-04-22T15-44-28Z -> 2021-05-11T23-27-41Z
Date: Sat, 15 May 2021 17:57:50 +0000
Message-ID: <123130.c841701356@nixpkgs.nixlore.dev>
In-Reply-To: <123130@nixpkgs.nixlore.dev>
References: <123130@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123130#issuecomment-841701356
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123130` at 2de1fcb5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:33:3:
```
   |
33 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 123130` at 2de1fcb5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:33:3:
```
   |
33 |   patchPhase = ''
   |   ^
```
