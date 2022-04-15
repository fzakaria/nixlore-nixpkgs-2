From: "CohenCyril" <CohenCyril@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] coqPackages.trakt: init at 1.0, coqPackages.smtcoq: init at itp22
Date: Fri, 15 Apr 2022 15:06:30 +0000
Message-ID: <162265.c1100163907@nixpkgs.nixlore.dev>
In-Reply-To: <162265@nixpkgs.nixlore.dev>
References: <162265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162265#issuecomment-1100163907
X-GitHub-Login: CohenCyril
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
nix-build -A cvc4
these derivations will be built:
  /nix/store/s12fa4gvhv4nkll56nmhjm2dbm5v03y8-cln-1.3.6.drv
  /nix/store/lg77x1k703m73xdizw40nblmgyny57ic-cvc4-1.8.drv
these paths will be fetched (82.92 MiB download, 199.37 MiB unpacked):
  /nix/store/7hl64m5n08z8hqclm2mvqj4ka4i32q47-gnome-vfs-2.24.4
  /nix/store/ahl8r4p0cnqwrqapp5546gd7idz4vrhg-openjdk-8u322-ga
  /nix/store/bdxvdpcn56qam3wv0pm1nb39747a7dli-openjdk-8u322-ga-jre
  /nix/store/ixsi2hwc2w5awxkhjxqk4fr5lfa725v2-antlr-3.4
copying path '/nix/store/7hl64m5n08z8hqclm2mvqj4ka4i32q47-gnome-vfs-2.24.4' from 'https://cache.nixos.org'...
building '/nix/store/s12fa4gvhv4nkll56nmhjm2dbm5v03y8-cln-1.3.6.drv'...
unpacking sources
unpacking source archive /nix/store/3jzdpn5lg48dkm6ci6zyg0s8vfkd5r3h-cln
source root is cln
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
installing
install flags: SHELL=/nix/store/30j23057fqnnc1p4jqmq73p0gxgn0frq-bash-5.1-p16/bin/bash install
make: *** No rule to make target 'install'.  Stop.
builder for '/nix/store/s12fa4gvhv4nkll56nmhjm2dbm5v03y8-cln-1.3.6.drv' failed with exit code 2
cannot build derivation '/nix/store/lg77x1k703m73xdizw40nblmgyny57ic-cvc4-1.8.drv': 1 dependencies couldn't be built
error: build of '/nix/store/lg77x1k703m73xdizw40nblmgyny57ic-cvc4-1.8.drv' failed
```
