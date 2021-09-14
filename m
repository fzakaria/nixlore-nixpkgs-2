From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio-client: 2021-07-27T06-46-19Z -> 2021-09-02T09-21-27Z
Date: Tue, 14 Sep 2021 17:11:39 +0000
Message-ID: <137851.c919349455@nixpkgs.nixlore.dev>
In-Reply-To: <137851@nixpkgs.nixlore.dev>
References: <137851@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137851#issuecomment-919349455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137851` at 88433eb5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio-client

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 137851` at 88433eb5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio-client

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/networking/minio-client/default.nix:18:3:
```
   |
18 |   patchPhase = ''
   |   ^
```
