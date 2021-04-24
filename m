From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stlink: 1.6.0 -> 1.7.0
Date: Sat, 24 Apr 2021 23:45:46 +0000
Message-ID: <120570.c826167955@nixpkgs.nixlore.dev>
In-Reply-To: <120570@nixpkgs.nixlore.dev>
References: <120570@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120570#issuecomment-826167955
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120570` at 6d1c419e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- stlink

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/misc/stlink/default.nix:23:3:
```
   |
23 |   patchPhase = ''
   |   ^
```
