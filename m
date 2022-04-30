From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coccinelle: 1.1.0 -> 1.1.1
Date: Sat, 30 Apr 2022 15:51:23 +0000
Message-ID: <171019.c1114009849@nixpkgs.nixlore.dev>
In-Reply-To: <171019@nixpkgs.nixlore.dev>
References: <171019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171019#issuecomment-1114009849
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay, not sure if this is new, but `coccinelle` seems to be broken at runtime:

```
warning: Can't find macro file: /nix/store/kx74nbrxcvf0695qm74sz0qp72n724i9-coccinelle-1.1.1/bin/lib/coccinelle/standard.h
```

I tried running `cvehound` (which uses `coccinelle`'s `spatch` binary) and every invocation of `spatch` it does fails.
