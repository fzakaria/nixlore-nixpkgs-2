From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: firefox fails to build, blocks 20.09 and unstable
Date: Sat, 07 Nov 2020 15:49:48 +0000
Message-ID: <103070.c723461659@nixpkgs.nixlore.dev>
In-Reply-To: <103070@nixpkgs.nixlore.dev>
References: <103070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103070#issuecomment-723461659
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can build firefox locally too, using the release-20.09 branch as of commit e79793fd8596d193e09336b2d0d2629e3b8d4888 

```
...
checking for references to /build/ in /nix/store/b6jdiba838arrwap0cgf4qv91n0vy7pm-firefox-unwrapped-82.0.2...
running install tests
Mozilla Firefox 82.0.2
building '/nix/store/nf0idfzgdl0xfw3q7vydy7xcy2rw84yv-firefox-82.0.2.drv'...
/nix/store/zj8i7q9sx3j4mw6m72jymj3zy1ry1xyr-firefox-82.0.2
```

On master it is even in the binary cache.
