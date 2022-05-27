From: "hamburger1984" <hamburger1984@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] Plasma 5.25
Date: Fri, 27 May 2022 07:06:22 +0000
Message-ID: <173794.c1139345178@nixpkgs.nixlore.dev>
In-Reply-To: <173794@nixpkgs.nixlore.dev>
References: <173794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173794#issuecomment-1139345178
X-GitHub-Login: hamburger1984
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Thanks for doing this!
> 
> It looks like `xdg-desktop-portal-kde` ≥5.24.90 requires `plasma-wayland-protocols` ≥1.7.0; I made a PR to your fork for that.
> 
> Other than that, `libkscreen` doesn't seem to build:
> 
> ```shell
> $ nix build github:hamburger1984/nixpkgs/plasma-5.25-beta#plasma5Packages.libkscreen
> ```
> 
> ```
> /build/libkscreen-5.24.90/src/doctor/dpmsclient.cpp:19:10: fatal error: qwayland-dpms.h: No such file or directory
>    19 | #include "qwayland-dpms.h"
>       |          ^~~~~~~~~~~~~~~~~
> compilation terminated.
> ```
> 
> I can't figure out which dependency is supposed to provide that (maybe `qtwayland`? but I'm not familiar with how the Qt stuff is packaged), so I thought I'd leave it here in case anyone else has ideas.

I merged your PR into this one. Will have another look at this whole topic later today or during the weekend.
