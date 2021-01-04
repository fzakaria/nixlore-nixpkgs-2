From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.aiosqlite: 0.12.0 -> 0.16.0
Date: Mon, 04 Jan 2021 00:08:39 +0000
Message-ID: <108308.c753696984@nixpkgs.nixlore.dev>
In-Reply-To: <108308@nixpkgs.nixlore.dev>
References: <108308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108308#issuecomment-753696984
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a semi-automatic executed nixpkgs-review which does not build all packages (e.g. lumo, tensorflow or pytorch)
If you find some bugs or got suggestions for further things to search or run please reach out to SuperSandro2000 on IRC.

Result of `nixpkgs-review pr 108308` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

4 packages marked as broken and skipped:

- python39Packages.databases
- python39Packages.fastapi
- python39Packages.orm
- python39Packages.starlette

  6 packages failed to build and are new build failures:

- python37Packages.fastapi: log was empty
- python37Packages.orm: log https://hastebin.com/raw/iquhozokob <https://hastebin.com/raw/iquhozokob>
- python37Packages.starlette: log https://hastebin.com/raw/yonupepowo <https://hastebin.com/raw/yonupepowo>
- python38Packages.fastapi: log https://hastebin.com/raw/yonupepowo <https://hastebin.com/raw/yonupepowo>
- python38Packages.orm: log https://hastebin.com/raw/yonupepowo <https://hastebin.com/raw/yonupepowo>
- python38Packages.starlette: log https://hastebin.com/raw/qagedutoxu <https://hastebin.com/raw/qagedutoxu>

5 packages built:

- python37Packages.aiosqlite
- python37Packages.databases
- python38Packages.aiosqlite
- python38Packages.databases
- python39Packages.aiosqlite

Build failures are fixed by me already and are unrelated to this PR.
