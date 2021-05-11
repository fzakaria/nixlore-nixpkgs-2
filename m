From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] communi: fix darwin build
Date: Tue, 11 May 2021 10:36:38 +0000
Message-ID: <122563.c838242946@nixpkgs.nixlore.dev>
In-Reply-To: <122563@nixpkgs.nixlore.dev>
References: <122563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122563#issuecomment-838242946
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 122563` at 64945fc7 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- communi

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/networking/irc/communi/default.nix:19:3:
```
   |
19 |   enableParallelBuilding = true;
   |   ^
```
--------

Result of `nixpkgs-review pr 122563` at 64945fc7 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- communi
