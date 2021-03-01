From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flyway: 7.5.3 -> 7.5.4
Date: Mon, 01 Mar 2021 05:53:23 +0000
Message-ID: <114724.c787664646@nixpkgs.nixlore.dev>
In-Reply-To: <114724@nixpkgs.nixlore.dev>
References: <114724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114724#issuecomment-787664646
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114724` at eb29a470 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- flyway <https://gist.github.com/5a377144f3786fcbc9412b14d2486fb7>

  1 suggestion:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/flyway/default.nix:15:7:
```
   |
15 |       installPhase = ''
   |       ^
```
