From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gnomeExtension.disable-unredirect: init at unstable-2021-01-17
Date: Fri, 02 Apr 2021 11:37:40 +0000
Message-ID: <118310.c812493455@nixpkgs.nixlore.dev>
In-Reply-To: <118310@nixpkgs.nixlore.dev>
References: <118310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118310#issuecomment-812493455
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118310` at c443b363 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gnomeExtensions.disable-unredirect

  4 suggestions:

- warning: unused-argument

Unused argument: `gnome3`.
Near pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix:1:39:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gnome3, gettext }:
  |                                       ^
```
- warning: unused-argument

Unused argument: `gettext`.
Near pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix:1:47:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gnome3, gettext }:
  |                                               ^
```
- warning: unused-argument

Unused argument: `glib`.
Near pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, glib, gnome3, gettext }:
  |                                 ^
```
- warning: missing-phase-hooks <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-phase-hooks.md>

`installPhase` should probably contain `runHook preInstall` and `runHook postInstall`.

Near pkgs/desktops/gnome-3/extensions/disable-unredirect/default.nix:16:3:
```
   |
16 |   installPhase = ''
   |   ^
```
