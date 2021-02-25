From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] minio: 2021-02-19T04-38-02Z -> 2021-02-24T18-44-45Z
Date: Thu, 25 Feb 2021 13:13:20 +0000
Message-ID: <114360.c785885390@nixpkgs.nixlore.dev>
In-Reply-To: <114360@nixpkgs.nixlore.dev>
References: <114360@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114360#issuecomment-785885390
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114360` at e56cd096 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- minio <https://gist.github.com/faef419878735f1b101e02b121fafc28>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/minio/default.nix:20:3:
```
   |
20 |   patchPhase = ''
   |   ^
```
