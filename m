From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2021.720.0 -> 2021.815.0
Date: Wed, 18 Aug 2021 12:55:27 +0000
Message-ID: <134422.c901091290@nixpkgs.nixlore.dev>
In-Reply-To: <134422@nixpkgs.nixlore.dev>
References: <134422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134422#issuecomment-901091290
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 134422` at 3e81d05b run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- osu-lazer

  2 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/games/osu-lazer/default.nix:100:3:
```
    |
100 |   fixupPhase = ''
    |   ^
```
- warning: unused-argument

Unused argument: `alsa-plugins`.
Near pkgs/games/osu-lazer/default.nix:3:49:
```
  |
3 | , ffmpeg_4, alsa-lib, SDL2, lttng-ust, numactl, alsa-plugins
  |                                                 ^
```
