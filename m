From: "bzizou" <bzizou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python310Packages.asf-search: 4.0.3 -> 5.0.0
Date: Tue, 19 Jul 2022 13:58:47 +0000
Message-ID: <182082.r1043489762@nixpkgs.nixlore.dev>
In-Reply-To: <182082@nixpkgs.nixlore.dev>
References: <182082@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182082#pullrequestreview-1043489762
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM
Note; this module does not report it's version:
```
Python 3.10.5 (main, Jun  6 2022, 12:05:50) [GCC 11.3.0] on linux
Type "help", "copyright", "credits" or "license" for more information.
>>> import asf_search
>>> print(asf_search.__version__)
0.0.0
```

Reviewed-by: bzizou <bzizou@users.noreply.github.com>
