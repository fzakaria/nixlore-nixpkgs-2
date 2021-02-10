From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.uvloop: 0.14.0 -> 0.15.0
Date: Wed, 10 Feb 2021 15:24:57 +0000
Message-ID: <112657.r587730070@nixpkgs.nixlore.dev>
In-Reply-To: <112657@nixpkgs.nixlore.dev>
References: <112657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112657#pullrequestreview-587730070
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

- [x] package build (see https://github.com/NixOS/nixpkgs/pull/112657#issuecomment-776778255)
- [ ] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-112657/results/python38Packages.uvloop/lib/python3.8/site-packages]$ python
Python 3.8.7 (default, Dec 21 2020, 17:18:55) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import uvloop
>>> import asyncio
>>> asyncio.set_event_loop_policy(uvloop.EventLoopPolicy())
>>> async def main():
...     print(1)
... 
>>> uvloop.install()
>>> asyncio.run(main())
1
```

Sees to work :smile:
