From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libvdpau-va-gl: drop obsolete ffmpeg_3 dependency
Date: Thu, 20 May 2021 03:12:22 +0000
Message-ID: <123757.c844651384@nixpkgs.nixlore.dev>
In-Reply-To: <123757@nixpkgs.nixlore.dev>
References: <123757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/123757#issuecomment-844651384
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 123757` at 3bd0e3b5 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  3 packages built successfully:

- driversi686Linux.libvdpau-va-gl
- libvdpau-va-gl
- tests.trivial

  1 suggestion:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`lgpl3` is a deprecated license, please check if project uses `lgpl3Plus` or `lgpl3Only` and change `meta.license` accordingly.

Near pkgs/development/libraries/libvdpau-va-gl/default.nix:23:5:
```
   |
23 |     license = licenses.lgpl3;
   |     ^
```
--------

Result of `nixpkgs-review pr 123757` at 3bd0e3b5 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- libvdpau-va-gl
