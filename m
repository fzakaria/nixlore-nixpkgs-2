From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python38Packages.ijson: 3.1.3 -> 3.1.4
Date: Wed, 17 Mar 2021 09:08:22 +0000
Message-ID: <116079.r614066096@nixpkgs.nixlore.dev>
In-Reply-To: <116079@nixpkgs.nixlore.dev>
References: <116079@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116079#pullrequestreview-614066096
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

- [x] package built (see https://github.com/NixOS/nixpkgs/pull/116079#issuecomment-800912770)
- [x] all depending packages build
- [x] tested on x86_64

```bash
...ew/pr-116079/results/python38Packages.ijson/lib/python3.8/site-packages]$ python
Python 3.8.8 (default, Feb 19 2021, 11:04:50) 
[GCC 10.2.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import ijson
>>> data = open('/home/nix-pkg/nixpkgs/cities.json')
>>> objects = ijson.items(data, 'earth.europe.item')
>>> cities = (o for o in objects if o['type'] == 'city')
>>> for city in cities:
[...]
```

Update looks good to me.

Reviewed-by: fabaff <fabaff@users.noreply.github.com>
