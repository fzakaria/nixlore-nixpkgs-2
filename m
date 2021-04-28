From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] visualvm: 2.0.6 -> 2.0.7
Date: Wed, 28 Apr 2021 19:20:29 +0000
Message-ID: <121068.c828716174@nixpkgs.nixlore.dev>
In-Reply-To: <121068@nixpkgs.nixlore.dev>
References: <121068@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121068#issuecomment-828716174
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121068` at 69035540 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- visualvm

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern '/usr/bin/${awk}' doesn't match anything in file 'platform/lib/nbexec'
Near pkgs/development/tools/java/visualvm/default.nix:37:0:
```
   |
37 |     description = "A visual interface for viewing information about Java applications";
   | ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/development/tools/java/visualvm/default.nix:23:3:
```
   |
23 |   installPhase = ''
   |   ^
```
--------

Result of `nixpkgs-review pr 121068` at 69035540 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- visualvm
