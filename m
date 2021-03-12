From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] photoflare: 1.6.6 -> 1.6.7
Date: Fri, 12 Mar 2021 15:15:57 +0000
Message-ID: <116051.c797554556@nixpkgs.nixlore.dev>
In-Reply-To: <116051@nixpkgs.nixlore.dev>
References: <116051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116051#issuecomment-797554556
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 116051` at 8da9c302 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- photoflare <https://gist.github.com/a86849baf4b69c40aeb7b76693295797>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl3` is a deprecated license, check if project uses `gpl3Plus` or `gpl3Only` and change `meta.license` accordingly.

Near pkgs/applications/graphics/photoflare/default.nix:28:5:
```
   |
28 |     license = licenses.gpl3;
   |     ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/graphics/photoflare/default.nix:22:3:
```
   |
22 |   enableParallelBuilding = true;
   |   ^
```
