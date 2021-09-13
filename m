From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2021.815.0 -> 2021.907.0
Date: Mon, 13 Sep 2021 08:09:23 +0000
Message-ID: <137585.c917945995@nixpkgs.nixlore.dev>
In-Reply-To: <137585@nixpkgs.nixlore.dev>
References: <137585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137585#issuecomment-917945995
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137585` at 781a25e0 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- osu-lazer

  2 suggestions:

- warning: unused-argument

Unused argument: `alsa-plugins`.
Near pkgs/games/osu-lazer/default.nix:3:49:
```
  |
3 | , ffmpeg_4, alsa-lib, SDL2, lttng-ust, numactl, alsa-plugins
  |                                                 ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/games/osu-lazer/default.nix:100:3:
```
    |
100 |   fixupPhase = ''
    |   ^
```
