From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.python-engineio: build on macOS
Date: Sat, 13 Jun 2020 07:09:42 +0000
Message-ID: <90033.c643582488@nixpkgs.nixlore.dev>
In-Reply-To: <90033@nixpkgs.nixlore.dev>
References: <90033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90033#issuecomment-643582488
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Also tested building `appdaemon` on macOS, only one test is failing with `OSError: AF_UNIX path too long`, but that's because of [very long path to `tmp` directory](https://github.com/broadinstitute/cromwell/issues/3647), for example:
> `path = '/private/var/folders/y1/9_wlrg890x1g723s7mgn73wr0000gn/T/nix-build-python3.7-aiohttp-3.6.2.drv-0/tmp1a3nap4t/tmp.sock'`. Not sure why it's using different version of `aiohttp`.
> 
> Building `python37Packages.aiohttp` with `--check` is also failing on my machine, so this is probably local issue.

Can you either disable or fix new dependencies that are now failing because of enabling this?
