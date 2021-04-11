From: "r-rmcgibbo" <r-rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.discordpy: 1.7.0 -> 1.7.1
Date: Sun, 11 Apr 2021 09:18:34 +0000
Message-ID: <119113.c817276327@nixpkgs.nixlore.dev>
In-Reply-To: <119113@nixpkgs.nixlore.dev>
References: <119113@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119113#issuecomment-817276327
X-GitHub-Login: r-rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 119113` at 1b6d76ad run on aarch64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.discordpy
- python39Packages.discordpy

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'websockets>=6.0,!=7.0,!=8.0,!=8.0.1,<9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:47:0:
```
   |
47 |     description = "A python wrapper for the Discord API";
   | ^
```
--------

Result of `nixpkgs-review pr 119113` at 1b6d76ad run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built successfully:

- python38Packages.discordpy
- python39Packages.discordpy

  1 suggestion:

- warning: stale-substitute <https://github.com/jtojnar/nixpkgs-hammering/blob/master/explanations/stale-substitute.md>

Stale substituteInPlace detected.
substituteStream(): WARNING: pattern 'websockets>=6.0,!=7.0,!=8.0,!=8.0.1,<9.0' doesn't match anything in file 'requirements.txt'
Near pkgs/development/python-modules/discordpy/default.nix:47:0:
```
   |
47 |     description = "A python wrapper for the Discord API";
   | ^
```
