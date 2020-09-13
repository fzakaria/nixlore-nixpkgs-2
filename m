From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.brother: 0.1.14 -> 0.1.17
Date: Sun, 13 Sep 2020 16:24:42 +0000
Message-ID: <97907.r487320983@nixpkgs.nixlore.dev>
In-Reply-To: <97907@nixpkgs.nixlore.dev>
References: <97907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97907#pullrequestreview-487320983
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

this packages uses async/await, thus only>=python3.8
```

self = <brother.Brother object at 0x7ffff4ff5590>

    async def async_update(self):  # pylint:disable=too-many-branches
        """Update data from printer."""
>       raw_data = await self._get_data()
E       TypeError: object NoneType can't be used in 'await' expression

brother/__init__.py:67: TypeError
```
