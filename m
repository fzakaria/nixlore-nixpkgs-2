From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] betterlockscreen: readd patch for i3color
Date: Wed, 26 May 2021 09:17:42 +0000
Message-ID: <124473.c848610936@nixpkgs.nixlore.dev>
In-Reply-To: <124473@nixpkgs.nixlore.dev>
References: <124473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124473#issuecomment-848610936
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 124473` at 8f23eb07 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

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

Result of `nixpkgs-review pr 124473` at 8f23eb07 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- betterlockscreen

  2 suggestions:

- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/misc/screensavers/betterlockscreen/default.nix:19:15:
```
   |
19 |   patches = [ ./replace-i3lock.patch ];
   |               ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/misc/screensavers/betterlockscreen/default.nix:21:3:
```
   |
21 |   installPhase =
   |   ^
```
