From: "YellowOnion" <YellowOnion@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bcachefs: EOL kernel, out of date, unstable.
Date: Wed, 05 May 2021 10:30:45 +0000
Message-ID: <121767.c832584431@nixpkgs.nixlore.dev>
In-Reply-To: <121767@nixpkgs.nixlore.dev>
References: <121767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121767#issuecomment-832584431
X-GitHub-Login: YellowOnion
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think you're right, I don't think it should have been merged in to nixpkgs, especially with how much of a "hack" it is at the moment, maybe NUR would be a better place.


I wouldn't mind maintaining something on NUR but I can't even get my kernel to compile with the diff applied. And have zero clue how to inspect the failed build to figure what the problem is.

```
  CC [M]  drivers/gpu/drm/nouveau/nouveau_led.o
  LD [M]  drivers/gpu/drm/nouveau/nouveau.o
  AR      drivers/gpu/built-in.a
  AR      drivers/built-in.a
make: *** [../Makefile:185: __sub-make] Error 2
note: keeping build directory '/tmp/nix-build-linux-5.10.30.drv-0'
builder for '/nix/store/73rbks2yv3sxm4zmcpxkx9daa1bg6hkp-linux-5.10.30.drv' failed with exit code 2
```
