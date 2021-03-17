From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-03-12T00-00-47Z -> 2021-03-17T02-33-02Z
Date: Wed, 17 Mar 2021 15:35:56 +0000
Message-ID: <116637.c801182937@nixpkgs.nixlore.dev>
In-Reply-To: <116637@nixpkgs.nixlore.dev>
References: <116637@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116637#issuecomment-801182937
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116637` at e1cee092 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- minio <https://gist.github.com/217aa34a6176e964f86d70ba7bc9c66b>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
