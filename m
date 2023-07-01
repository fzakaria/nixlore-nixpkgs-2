From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] snowcrash: unstable-2021-04-29 -> unstable-2022-08-15
Date: Sat, 01 Jul 2023 10:30:15 +0000
Message-ID: <240883.r1508539805@nixpkgs.nixlore.dev>
In-Reply-To: <240883@nixpkgs.nixlore.dev>
References: <240883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240883#pullrequestreview-1508539805
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package builds (see https://github.com/NixOS/nixpkgs/pull/240883#issuecomment-1615836203)
- [ ] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-240883-1]$ ./results/snowcrash/bin/snowcrash -h
  ____    _   _    ___   __        __   ____   ____       _      ____    _   _
 / ___|  | \ | |  / _ \  \ \      / /  / ___| |  _ \     / \    / ___|  | | | |
 \___ \  |  \| | | | | |  \ \ /\ / /  | |     | |_) |   / _ \   \___ \  | |_| |
  ___) | | |\  | | |_| |   \ V  V /   | |___  |  _ <   / ___ \   ___) | |  _  |
 |____/  |_| \_|  \___/     \_/\_/     \____| |_| \_\ /_/   \_\ |____/  |_| |_|

	 -- A polyglot payload generator --

usage: snowcrash [-h|--help] [-o|--out "<value>"] [-l|--list] [-p|--payload
                 "<value>"] [-s|--sleep "<value>"] [--stdout]
[...]
```
Change looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
