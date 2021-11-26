From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: relax dependencies
Date: Fri, 26 Nov 2021 12:28:20 +0000
Message-ID: <147483.c979943484@nixpkgs.nixlore.dev>
In-Reply-To: <147483@nixpkgs.nixlore.dev>
References: <147483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147483#issuecomment-979943484
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Meh. Not sure if this is possible to fix on master...

Me neither. For now, I'm working on fixing the deps which were affected by `async_timeout-4.0.1` and `aiohttp-3.8.0`. I had to push back `httpx>0.2x.x`. as there is an overlap with `aiohttp`/`async_timeout`.

There is a big chance that we need a couple of new overrides for 2021.12.x. I will get to that if I have a "base line" established.
