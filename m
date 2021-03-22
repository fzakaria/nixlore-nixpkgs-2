From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2021.312.0 -> 2021.320.0
Date: Mon, 22 Mar 2021 18:36:20 +0000
Message-ID: <117232.c804299464@nixpkgs.nixlore.dev>
In-Reply-To: <117232@nixpkgs.nixlore.dev>
References: <117232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117232#issuecomment-804299464
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 117232` at 84a51159 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- osu-lazer

  3 suggestions:

- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/games/osu-lazer/default.nix:103:3:
```
    |
103 |   fixupPhase = ''
    |   ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Please add a comment on the line above, explaining the purpose of this patch.
Near pkgs/games/osu-lazer/default.nix:28:15:
```
   |
28 |   patches = [ ./bypass-tamper-detection.patch ];
   |               ^
```
- warning: unused-argument

Unused argument: `alsaPlugins`.
Near pkgs/games/osu-lazer/default.nix:3:48:
```
  |
3 | , ffmpeg_4, alsaLib, SDL2, lttng-ust, numactl, alsaPlugins
  |                                                ^
```
