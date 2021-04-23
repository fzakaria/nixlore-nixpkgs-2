From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] python3Packages.rokuecp: init at 0.8.1
Date: Fri, 23 Apr 2021 07:39:51 +0000
Message-ID: <120284.r643013154@nixpkgs.nixlore.dev>
In-Reply-To: <120284@nixpkgs.nixlore.dev>
References: <120284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120284#pullrequestreview-643013154
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/120284#issuecomment-825457777)
- [x] all depending packages build
- [x] tested on x86_64
```bash
...ew/pr-120284/results/python38Packages.rokuecp/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import asyncio
>>> from rokuecp import Roku
>>> async def main():
...     async with Roku("192.168.1.100") as roku:
...             print(roku)
... 
>>> loop = asyncio.get_event_loop()
>>> loop.run_until_complete(main())
<rokuecp.rokuecp.Roku object at 0x7f7c3534f610>
[...]                       
```
Change looks good to me. Issue was already mentioned (maintainer).

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
