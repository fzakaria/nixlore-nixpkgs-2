From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python37Packages.mautrix: 0.8.11 -> 0.8.12
Date: Sat, 06 Feb 2021 12:37:05 +0000
Message-ID: <112090.r584880999@nixpkgs.nixlore.dev>
In-Reply-To: <112090@nixpkgs.nixlore.dev>
References: <112090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112090#pullrequestreview-584880999
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112090#issuecomment-774470347)
- [ ] all depending packages build
- [x] library tested on x86_64
```bash
...ew/pr-112090]$ ./results/mautrix-telegram/bin/mautrix-telegram -h
usage: python -m mautrix-telegram [-h] [-c <path>] [-b <path>] [-n] [-g] [-r <path>]

A Matrix-Telegram puppeting bridge.

optional arguments:
  -h, --help            show this help message and exit
[...]
```
Looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
