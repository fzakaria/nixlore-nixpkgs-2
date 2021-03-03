From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-24T18-44-45Z -> 2021-03-01T04-20-55Z
Date: Wed, 03 Mar 2021 03:49:57 +0000
Message-ID: <114945.c789406909@nixpkgs.nixlore.dev>
In-Reply-To: <114945@nixpkgs.nixlore.dev>
References: <114945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114945#issuecomment-789406909
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114945` at 3ed5a6fe run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio <https://gist.github.com/f1d769b9893794928e84284417c8e8e7>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
