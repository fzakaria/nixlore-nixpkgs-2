From: "kirillrdy" <kirillrdy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: python311Packages.cchardet
Date: Sun, 02 Jul 2023 07:56:27 +0000
Message-ID: <239816.c1616431443@nixpkgs.nixlore.dev>
In-Reply-To: <239816@nixpkgs.nixlore.dev>
References: <239816@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239816#issuecomment-1616431443
X-GitHub-Login: kirillrdy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 

@tjni thank you very much for your summary, I am sure we can sort out a backport if it's necessary.

I'll just add one more bit of info, to clear confusion on my side

Original report claims that `Built from nixpkgs master (https://github.com/NixOS/nixpkgs/commit/c873717c6f81082f7cf8302017971520495a75fe)`

but from build logs ( in original report )

```
this derivation will be built:
  /nix/store/9gykg3l2pbfs6fdbmcs01bf06iyqwj5q-python3.11-cchardet-2.1.7.drv
```

but that commit already contains cchardet-2.1.8
