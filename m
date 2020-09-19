From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ghc won't bootstrap on aarch64-linux anymore
Date: Sat, 19 Sep 2020 09:57:12 +0000
Message-ID: <97407.c695193190@nixpkgs.nixlore.dev>
In-Reply-To: <97407@nixpkgs.nixlore.dev>
References: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407#issuecomment-695193190
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The same derivation builds fine here:

```
~/nixpkgs$ nix-store -r /nix/store/h1rf84jdgm54cwgawahbfd7irhk3sw43-happy-1.19.12.drv
warning: you did not specify '--add-root'; the result might be removed by the garbage collector
/nix/store/88b13147iaaicc586a8421frv07c50d8-happy-1.19.12-data
/nix/store/9l9i919v6929i8drv07cc8nmn3f3hr17-happy-1.19.12
```

(On an EC2 Graviton2 instance, 4K page size.)
