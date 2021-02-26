From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mpd: 0.22.5 -> 0.22.6
Date: Fri, 26 Feb 2021 08:17:47 +0000
Message-ID: <114444.c786487417@nixpkgs.nixlore.dev>
In-Reply-To: <114444@nixpkgs.nixlore.dev>
References: <114444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114444#issuecomment-786487417
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114444` at 09fe0bf3 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mpd <https://gist.github.com/6e249c0ff8323a51af4d0469a1b8a3c5>
- mpd-small <https://gist.github.com/bc1401a78c6e3dc604d13e1839e019da>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mpd/default.nix:176:9:
```
    |
176 |         license     = licenses.gpl2;
    |         ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/servers/mpd/default.nix:152:7:
```
    |
152 |       enableParallelBuilding = true;
    |       ^
```
--------

Result of `nixpkgs-review pr 114444` at 09fe0bf3 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- mpd <https://gist.github.com/81e0115343431a9aea1cff59848d7322>
- mpd-small <https://gist.github.com/dc32b338dc808ac9c8caf356dc43ad62>

  2 suggestions:

- warning: unclear-gpl <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unclear-gpl.md>

`gpl2` is a deprecated license, check if project uses `gpl2Plus` or `gpl2Only` and change `meta.license` accordingly.

Near pkgs/servers/mpd/default.nix:176:9:
```
    |
176 |         license     = licenses.gpl2;
    |         ^
```
- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/servers/mpd/default.nix:152:7:
```
    |
152 |       enableParallelBuilding = true;
    |       ^
```
