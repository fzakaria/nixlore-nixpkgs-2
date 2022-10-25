From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] uxn: 0.pre+unstable=2021-08-30 -> unstable-2022-10-22
Date: Tue, 25 Oct 2022 16:11:40 +0000
Message-ID: <197698.c1290813726@nixpkgs.nixlore.dev>
In-Reply-To: <197698@nixpkgs.nixlore.dev>
References: <197698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197698#issuecomment-1290813726
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

darwin is broken

```
unpacking source archive /private/tmp/nix-build-source.drv-0/1b2049e238df96f32335edf1c6db35bd09f8b42d.tar.gz
building '/nix/store/sv60hk684hnl0nxsqarj6ssxvfymyhxh-uxn-unstable-2022-10-22.drv'...
unpacking sources
unpacking source archive /nix/store/lg0d6dmgkg0amzagxnj4wx20hpgnlbig-source
source root is source
patching sources
building
Cleaning..
./build.sh: line 84: brew: command not found
Building..
ld: warning: option -s is obsolete and being ignored
clang-11: error: no such file or directory: '/lib/libSDL2.a'
clang-11: error: no such file or directory: '/nix/store/znbmpsnibwsvi39i9mggjg1mrcmxjksr-SDL2-2.24.0/lib/libSDL2.a'
error: builder for '/nix/store/sv60hk684hnl0nxsqarj6ssxvfymyhxh-uxn-unstable-2022-10-22.drv' failed with exit code 1;
```

we must overwrite UXNEMU_LDFLAGS since we don't use brew.
