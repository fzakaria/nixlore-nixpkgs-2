From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] calibre: 5.13.0 -> 5.16.1
Date: Mon, 19 Apr 2021 11:58:19 +0000
Message-ID: <119858.c822410680@nixpkgs.nixlore.dev>
In-Reply-To: <119858@nixpkgs.nixlore.dev>
References: <119858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119858#issuecomment-822410680
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119858` at c3d357bc run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built successfully:

- calibre

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/applications/misc/calibre/default.nix:65:3:
```
   |
65 |   enableParallelBuilding = true;
   |   ^
```
