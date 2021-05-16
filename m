From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer: 2021.502.0 -> 2021.515.0
Date: Sun, 16 May 2021 20:02:54 +0000
Message-ID: <123275.c841869857@nixpkgs.nixlore.dev>
In-Reply-To: <123275@nixpkgs.nixlore.dev>
References: <123275@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123275#issuecomment-841869857
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123275` at cf1db581 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- osu-lazer

  3 suggestions:

- warning: unused-argument

Unused argument: `alsaPlugins`.
Near pkgs/games/osu-lazer/default.nix:3:48:
```
  |
3 | , ffmpeg_4, alsaLib, SDL2, lttng-ust, numactl, alsaPlugins
  |                                                ^
```
- warning: missing-patch-comment <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/missing-patch-comment.md>

Consider adding a comment explaining the purpose of this patch on the line preceeding.
Near pkgs/games/osu-lazer/default.nix:28:15:
```
   |
28 |   patches = [ ./bypass-tamper-detection.patch ];
   |               ^
```
- warning: fixup-phase <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/fixup-phase.md>

`fixupPhase` should not be overridden, use `postFixup` instead.

Near pkgs/games/osu-lazer/default.nix:103:3:
```
    |
103 |   fixupPhase = ''
    |   ^
```
