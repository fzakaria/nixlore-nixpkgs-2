From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 5.11.0 -> 5.12.0
Date: Sun, 28 Feb 2021 20:42:58 +0000
Message-ID: <114689.c787519640@nixpkgs.nixlore.dev>
In-Reply-To: <114689@nixpkgs.nixlore.dev>
References: <114689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114689#issuecomment-787519640
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 114689` at 5b88b6cc run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- calibre <https://gist.github.com/cf8a31cda66d3df13fe9f39fd4849e09>

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/calibre/default.nix:65:3:
```
   |
65 |   enableParallelBuilding = true;
   |   ^
```
