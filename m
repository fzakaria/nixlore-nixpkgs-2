From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] afterburn: 5.0.0 -> 5.1.0
Date: Wed, 11 Aug 2021 05:44:46 +0000
Message-ID: <133453.c896518065@nixpkgs.nixlore.dev>
In-Reply-To: <133453@nixpkgs.nixlore.dev>
References: <133453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133453#issuecomment-896518065
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 133453` at 489a3c37 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- afterburn

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/tools/admin/afterburn/default.nix:19:3:
```
   |
19 |   patchPhase = ''
   |   ^
```
