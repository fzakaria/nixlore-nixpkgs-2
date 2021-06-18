From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xcfun: init at 2.1.1
Date: Fri, 18 Jun 2021 21:28:29 +0000
Message-ID: <127378.c864283736@nixpkgs.nixlore.dev>
In-Reply-To: <127378@nixpkgs.nixlore.dev>
References: <127378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127378#issuecomment-864283736
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 127378` at c0033749 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xcfun

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/science/chemistry/xcfun/default.nix:19:3:
```
   |
19 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 127378` at c0033749 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- xcfun

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/science/chemistry/xcfun/default.nix:19:3:
```
   |
19 |   enableParallelBuilding = true;
   |   ^
```
