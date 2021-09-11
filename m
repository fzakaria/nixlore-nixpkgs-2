From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] skytemple: 1.2.5 -> 1.3.0
Date: Sat, 11 Sep 2021 01:23:57 +0000
Message-ID: <137310.c917313034@nixpkgs.nixlore.dev>
In-Reply-To: <137310@nixpkgs.nixlore.dev>
References: <137310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/137310#issuecomment-917313034
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 137310` at 966eadef run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package skipped due to time constraints:

- skytemple

  8 packages built successfully:

- python38Packages.dungeon-eos
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python39Packages.dungeon-eos
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger

  1 suggestion:

- warning: unused-argument

Unused argument: `fetchpatch`.
Near pkgs/development/python-modules/skytemple-files/default.nix:2:65:
```
  |
2 | , ndspy, pillow, setuptools, skytemple-rust, tilequant, armips, fetchpatch
  |                                                                 ^
```
--------

Result of `nixpkgs-review pr 137310` at b435e06d run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  9 packages built successfully:

- python38Packages.dungeon-eos
- python38Packages.skytemple-dtef
- python38Packages.skytemple-files
- python38Packages.skytemple-ssb-debugger
- python39Packages.dungeon-eos
- python39Packages.skytemple-dtef
- python39Packages.skytemple-files
- python39Packages.skytemple-ssb-debugger
- skytemple
