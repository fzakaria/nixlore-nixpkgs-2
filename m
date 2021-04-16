From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gmrender-resurrect: 0.0.8 -> 0.0.9
Date: Fri, 16 Apr 2021 02:03:00 +0000
Message-ID: <119588.c820856456@nixpkgs.nixlore.dev>
In-Reply-To: <119588@nixpkgs.nixlore.dev>
References: <119588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119588#issuecomment-820856456
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119588` at b381d5e8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- gmrender-resurrect

  2 suggestions:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/tools/networking/gmrender-resurrect/default.nix:1:33:
```
  |
1 | { lib, stdenv, fetchFromGitHub, fetchpatch, autoreconfHook, pkg-config, makeWrapper, gstreamer
  |                                 ^
```
- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, please check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/tools/networking/gmrender-resurrect/default.nix:34:7:
```
   |
34 |       license = licenses.gpl2;
   |       ^
```
