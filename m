From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eclib: 20190909 -> 20210223
Date: Fri, 26 Feb 2021 08:11:56 +0000
Message-ID: <114425.c786484792@nixpkgs.nixlore.dev>
In-Reply-To: <114425@nixpkgs.nixlore.dev>
References: <114425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114425#issuecomment-786484792
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR causes new failures in `sage-tests`:
```
2 items had failures:
   1 of  21 in sage.libs.eclib.interface.mwrank_MordellWeil
   1 of  12 in sage.libs.eclib.interface.mwrank_MordellWeil.rank
    [192 tests, 2 failures, 7.43 s]
----------------------------------------------------------------------
sage -t --long --random-seed=0 /nix/store/hzbnf5frkybvq0lz9im74nb77460khlx-sage-src-9.2/src/sage/libs/eclib/interface.py  # 2 doctests failed
----------------------------------------------------------------------
```
