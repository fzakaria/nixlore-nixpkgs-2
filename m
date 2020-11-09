From: "energizah" <energizah@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] julia: init at 1.5
Date: Mon, 09 Nov 2020 05:14:56 +0000
Message-ID: <101933.c723759435@nixpkgs.nixlore.dev>
In-Reply-To: <101933@nixpkgs.nixlore.dev>
References: <101933@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101933#issuecomment-723759435
X-GitHub-Login: energizah
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

That success was on NixOS. On a CentOS machine where I don't have root, I can't build the julia_15 derivation.

```
3f7c8508930d32f45325c00ab87871fe4b9b570d:$ result/bin/nix-build -A julia_15
these derivations will be built:
  /nix/store/s0p31n7nidids7d514k1m22wlxdvs0dj-julia-1.5.2.drv
building '/nix/store/s0p31n7nidids7d514k1m22wlxdvs0dj-julia-1.5.2.drv'...
unpacking sources
unpacking source archive /nix/store/5rwcvdninf6vxan4lbvjhmdnc9g09mlv-source
cp: setting permissions for 'source': Invalid argument
do not know how to unpack source archive /nix/store/5rwcvdninf6vxan4lbvjhmdnc9g09mlv-source
builder for '/nix/store/s0p31n7nidids7d514k1m22wlxdvs0dj-julia-1.5.2.drv' failed with exit code 1
error: build of '/nix/store/s0p31n7nidids7d514k1m22wlxdvs0dj-julia-1.5.2.drv' failed
```
