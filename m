From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.ulid: init at 1.1.0
Date: Wed, 27 Sep 2023 08:41:46 +0000
Message-ID: <247911.c1736961394@nixpkgs.nixlore.dev>
In-Reply-To: <247911@nixpkgs.nixlore.dev>
References: <247911@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247911#issuecomment-1736961394
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for your contribution! I had to use a ULID library a year or two ago, and found that ulid-py seems to be no longer maintained: [the last release was in 2020](https://pypi.org/project/ulid-py/#history) and [the last commit in 2021](https://github.com/ahawker/ulid/commits/master). It also seems to support only up to Python 3.8, which is [EOL in only a year](https://www.python.org/downloads/).

[python-ulid](https://pypi.org/project/python-ulid/), on the other hand, released last week and seems to be well maintained, although [the source](https://github.com/mdomke/python-ulid) was a bit tricky to navigate to. IIRC it has a slightly different API, but it's easy to use. Would you be interested in using/packaging that implementation instead?
