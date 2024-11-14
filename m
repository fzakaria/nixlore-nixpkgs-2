From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python39Packages.aiohttp` build failure on x86_64-linux as of `852f4bea`
Date: Thu, 14 Nov 2024 13:51:05 +0000
Message-ID: <230597.c2476408256@nixpkgs.nixlore.dev>
In-Reply-To: <230597@nixpkgs.nixlore.dev>
References: <230597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230597#issuecomment-2476408256
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: aiohttp 3.11.0 reintroduces pytest-xdist with `--numprocesses=auto`, so I'm giving it another chance.

http://github.com/aio-libs/aiohttp/commit/8482975cf9e9f1911a756820c150410af2d8456c
