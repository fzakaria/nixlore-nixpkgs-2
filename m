From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libxc: 5.1.0 -> 5.1.2
Date: Sun, 14 Feb 2021 17:27:40 +0000
Message-ID: <113129.c778809928@nixpkgs.nixlore.dev>
In-Reply-To: <113129@nixpkgs.nixlore.dev>
References: <113129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113129#issuecomment-778809928
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 113129` at 32a03ff8 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libxc <https://gist.github.com/b29117c3119446cdb99879e0cbe27105>
- octopus <https://gist.github.com/f10a2f31efcdbc4ace0f4f365cef4b7f>

  1 suggestion:

- warning: unnecessary-parallel-building <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/unnecessary-parallel-building.md>

Meson, CMake and qmake already set `enableParallelBuilding = true` by default so it is not necessary.

Near pkgs/development/libraries/libxc/default.nix:31:3:
```
   |
31 |   enableParallelBuilding = true;
   |   ^
```
