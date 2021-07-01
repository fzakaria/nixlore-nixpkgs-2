From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sage: import sphinx and sympy update patches, update pari 2.13 patch
Date: Thu, 01 Jul 2021 18:53:29 +0000
Message-ID: <128831.c872475104@nixpkgs.nixlore.dev>
In-Reply-To: <128831@nixpkgs.nixlore.dev>
References: <128831@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128831#issuecomment-872475104
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

OfBorg failure seems real:
```
sage -t --long --random-seed=0 /nix/store/74hcv2wdhfr7qy0qv2dyvib6680qnl16-sage-src-9.3/src/sage/misc/trace.py
**********************************************************************
File "/nix/store/74hcv2wdhfr7qy0qv2dyvib6680qnl16-sage-src-9.3/src/sage/misc/trace.py", line 66, in sage.misc.trace.trace
Failed example:
    print(s.before[s.before.find(b'--'):].decode())
Expected:
    --...
    ...ipdb> c
    ...2 * 5...
Got:
    --Call--
    > <CSI-0;32m>/nix/store/0ipf5dj3dhbb00
**********************************************************************
1 item had failures:
   1 of  11 in sage.misc.trace.trace
    [10 tests, 1 failure, 6.00 s]
```
