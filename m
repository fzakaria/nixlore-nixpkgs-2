From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.6.0 -> 1.7.0
Date: Sun, 04 Apr 2021 15:12:11 +0000
Message-ID: <118466.c813049366@nixpkgs.nixlore.dev>
In-Reply-To: <118466@nixpkgs.nixlore.dev>
References: <118466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118466#issuecomment-813049366
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 118466` at 58876f23 run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.discordpy
- python39Packages.discordpy

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'aiohttp>=3.6.0,<3.7.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:48:0:
```
   |
48 |     description = "A python wrapper for the Discord API";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'websockets>=6.0,!=7.0,!=8.0,!=8.0.1,<9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:48:0:
```
   |
48 |     description = "A python wrapper for the Discord API";
   | ^
```
--------

Result of `nixpkgs-review pr 118466` at 58876f23 run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.discordpy
- python39Packages.discordpy

  2 suggestions:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'websockets>=6.0,!=7.0,!=8.0,!=8.0.1,<9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:48:0:
```
   |
48 |     description = "A python wrapper for the Discord API";
   | ^
```
- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'aiohttp>=3.6.0,<3.7.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:48:0:
```
   |
48 |     description = "A python wrapper for the Discord API";
   | ^
```
