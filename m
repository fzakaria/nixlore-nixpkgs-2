From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dapper: 0.5.5 -> 0.5.6
Date: Thu, 04 Mar 2021 14:33:23 +0000
Message-ID: <115085.c790660695@nixpkgs.nixlore.dev>
In-Reply-To: <115085@nixpkgs.nixlore.dev>
References: <115085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115085#issuecomment-790660695
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 115085` at 136efed8 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- dapper <https://gist.github.com/50d21054b4348b2e8f522c38f7277d35>

  1 suggestion:

- warning: patch-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/patch-phase.md>

`patchPhase` should not be overridden, use `postPatch` instead.

Near pkgs/development/tools/dapper/default.nix:18:4:
```
   |
18 |    patchPhase = ''
   |    ^
```
