From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python27: mark as vulnerable/insecure
Date: Mon, 02 Jan 2023 17:45:29 +0000
Message-ID: <201859.c1369116201@nixpkgs.nixlore.dev>
In-Reply-To: <201859@nixpkgs.nixlore.dev>
References: <201859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201859#issuecomment-1369116201
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> No, it must be built with a [python2 interpreter](https://foss.heptapod.net/pypy/pypy/-/issues/3558): we either implement a bootstrap chain like pypy2 (binary) -> pypy2 -> pypy3 or drop it.

That issue looks pretty stale and ignored.

> Also, the only package I see depending on `pypy` is `cvs2svn`, which is unnmantained too.

#208782

---

Does someone want to maintain pypy? If not then we just mark it broken. For now it is just being removed from the maintainer cache. If we drop python2 eventually and still no one fixed it then the package is truly unmaintained and should be removed.
