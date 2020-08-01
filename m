From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vulture: init at 1.6
Date: Sat, 01 Aug 2020 21:07:56 +0000
Message-ID: <94396.r459604038@nixpkgs.nixlore.dev>
In-Reply-To: <94396@nixpkgs.nixlore.dev>
References: <94396@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94396#pullrequestreview-459604038
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution! The code looks good.

It seems dependencies are missing:

```
ERROR: could not install deps [coverage, pytest, pytest-cov]; v = InvocationError(u'/build/vulture-1.6/.tox/py/bin/python -m pip install coverage pytest pytest-cov', 1)

3 packages failed to build:
python27Packages.vulture python37Packages.vulture python38Packages.vulture
```

https://gist.github.com/davidak/71903b64737e4d30a6e287c754c1e3ac
