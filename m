From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-03-10T05-11-33Z -> 2021-03-12T00-00-47Z
Date: Sat, 13 Mar 2021 09:14:41 +0000
Message-ID: <116155.c798001800@nixpkgs.nixlore.dev>
In-Reply-To: <116155@nixpkgs.nixlore.dev>
References: <116155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116155#issuecomment-798001800
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116155` at c812b565 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio <https://gist.github.com/278b3a4c460ba8b1d6b42288cb529a01>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
