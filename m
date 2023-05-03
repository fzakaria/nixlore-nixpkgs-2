From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] arrow-cpp: 11.0.0 -> 12.0.0
Date: Wed, 03 May 2023 02:54:57 +0000
Message-ID: <229356.c1532400364@nixpkgs.nixlore.dev>
In-Reply-To: <229356@nixpkgs.nixlore.dev>
References: <229356@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229356#issuecomment-1532400364
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> #229254 should hopefully fix the test failure in dask.

That seems to be the case, that PR still fails with:
```
ERROR: Could not find a version that satisfies the requirement distributed>=2.4.0 (from dask-ml) (from versions: none)
ERROR: No matching distribution found for distributed>=2.4.0
```
but that's unrelated.
