From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen: 3.1.1 -> 3.2.0
Date: Mon, 31 May 2021 01:20:28 +0000
Message-ID: <125016.c851106246@nixpkgs.nixlore.dev>
In-Reply-To: <125016@nixpkgs.nixlore.dev>
References: <125016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125016#issuecomment-851106246
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 125016` at 7a2c561b run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/screensavers/betterlockscreen/default.nix:19:15:
```
   |
19 |   patches = [ ./replace-i3lock.patch ];
   |               ^
```
--------

Result of `nixpkgs-review pr 125016` at 7a2c561b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  2 suggestions:

- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/screensavers/betterlockscreen/default.nix:19:15:
```
   |
19 |   patches = [ ./replace-i3lock.patch ];
   |               ^
```
