From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jamulus: 3.6.2 -> 3.7.0
Date: Tue, 23 Mar 2021 10:33:02 +0000
Message-ID: <117337.c804793871@nixpkgs.nixlore.dev>
In-Reply-To: <117337@nixpkgs.nixlore.dev>
References: <117337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117337#issuecomment-804793871
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117337` at 40dfc623 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jamulus

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/jamulus/default.nix:23:5:
```
   |
23 |     license = lib.licenses.gpl2; # linked in git repo, at least
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/jamulus/default.nix:1:39:
```
  |
1 | { mkDerivation, lib, fetchFromGitHub, fetchpatch, pkg-config, qtscript, qmake, libjack2
  |                                       ^
```
--------

Result of `nixpkgs-review pr 117337` at 40dfc623 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- jamulus

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/applications/audio/jamulus/default.nix:23:5:
```
   |
23 |     license = lib.licenses.gpl2; # linked in git repo, at least
   |     ^
```
- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/applications/audio/jamulus/default.nix:1:39:
```
  |
1 | { mkDerivation, lib, fetchFromGitHub, fetchpatch, pkg-config, qtscript, qmake, libjack2
  |                                       ^
```
