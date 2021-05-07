From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xjobs: init at 20200726
Date: Fri, 07 May 2021 08:39:24 +0000
Message-ID: <121999.c834176677@nixpkgs.nixlore.dev>
In-Reply-To: <121999@nixpkgs.nixlore.dev>
References: <121999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121999#issuecomment-834176677
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 121999` at 9956e14e run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xjobs

  3 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/tools/misc/xjobs/default.nix:27:3:
```
   |
27 |   installPhase = ''
   |   ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`checkPhase` should probably contain `runHook preCheck` and `runHook postCheck`.

Near pkgs/tools/misc/xjobs/default.nix:23:3:
```
   |
23 |   checkPhase = ''
   |   ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/misc/xjobs/default.nix:37:5:
```
   |
37 |     license = licenses.gpl2;
   |     ^
```
--------

Result of `nixpkgs-review pr 121999` at 6507851b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xjobs
