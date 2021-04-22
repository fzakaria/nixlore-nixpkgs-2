From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: 5.1.2 -> 5.1.3
Date: Thu, 22 Apr 2021 13:59:12 +0000
Message-ID: <120212.c824866706@nixpkgs.nixlore.dev>
In-Reply-To: <120212@nixpkgs.nixlore.dev>
References: <120212@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120212#issuecomment-824866706
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 120212` at 3f454af6 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- libxc
- octopus

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/libxc/default.nix:31:3:
```
   |
31 |   enableParallelBuilding = true;
   |   ^
```
