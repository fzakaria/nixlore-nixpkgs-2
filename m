From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] stdenv: Fix nounset issues
Date: Sat, 02 Sep 2023 00:22:23 +0000
Message-ID: <245909.c1703555270@nixpkgs.nixlore.dev>
In-Reply-To: <245909@nixpkgs.nixlore.dev>
References: <245909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245909#issuecomment-1703555270
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Interesting, gnu-config fails on darwin with
```
> unpacking sources
> /nix/store/ngg1cv31c8c7bcm2n8ww4g06nq7s4zhm-set-source-date-epoch-to-latest.sh: line 31: sourceRoot: unbound variable
```

I think I'll just split the separate-debug-info change in to a separate PR and close this.
