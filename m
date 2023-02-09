From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libpgf: 7.21.2 -> 7.21.7
Date: Thu, 09 Feb 2023 21:05:58 +0000
Message-ID: <215540.r1292018681@nixpkgs.nixlore.dev>
In-Reply-To: <215540@nixpkgs.nixlore.dev>
References: <215540@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215540#pullrequestreview-1292018681
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Changes looks good, nixpkgs-review happy on x86_64, `pdf` works fine.

Result of `nixpkgs-review pr 215540` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  2 packages built:

- libpgf
- pgf_graphics
```
Version 7.21.7, (Thu, 18 Feb 2021)
------------------------------------

1. The new version is a minor bug fix of versions 7.15.25 to 7.21.2.

2. This bug fix is for ROI decoding only. This bug fix is necessary if several 
   Read() and ResetStreamPos() operations are called with the same PGFimage
   object after a single Open() call.

```

Reviewed-by: LeSuisse <LeSuisse@users.noreply.github.com>
