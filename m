From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rkrlv2: beta_2 -> beta_3
Date: Thu, 31 Dec 2020 13:43:38 +0000
Message-ID: <108043.r560353155@nixpkgs.nixlore.dev>
In-Reply-To: <108043@nixpkgs.nixlore.dev>
References: <108043@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108043#pullrequestreview-560353155
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Seems this is broken on aarch64 - https://github.com/NixOS/nixpkgs/pull/108043/checks?check_run_id=1630340467

Can you please add the following to `meta`?

```
    broken = stdenv.isAarch64; # g++: error: unrecognized command line option '-mfpmath=sse'
```
