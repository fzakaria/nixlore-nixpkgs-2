From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ncdns: 2020-11-22 -> 2021-07-18
Date: Wed, 08 Sep 2021 23:35:08 +0000
Message-ID: <137137.c915642525@nixpkgs.nixlore.dev>
In-Reply-To: <137137@nixpkgs.nixlore.dev>
References: <137137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137137#issuecomment-915642525
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137137` at 77bc057a run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- ncdns

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/servers/dns/ncdns/default.nix:82:3:
```
   |
82 |   patchPhase = ''
   |   ^
```
