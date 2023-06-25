From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] darktile: 0.0.10 -> 0.0.11
Date: Sun, 25 Jun 2023 16:43:59 +0000
Message-ID: <221013.r1497131568@nixpkgs.nixlore.dev>
In-Reply-To: <221013@nixpkgs.nixlore.dev>
References: <221013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221013#pullrequestreview-1497131568
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When trying to build this locally it fails with this error:
```
unpacking source archive /build/v0.0.11.tar.gz
building '/nix/store/hblg3h8af892lhfajznx0wb1h1py5rzb-darktile-0.0.11.drv'...
unpacking sources
unpacking source archive /nix/store/g86grmn1dlm8chpc97szc85vf4gq5lqx-source
source root is source
patching sources
configuring
no configure script, doing nothing
building
build flags: SHELL=/nix/store/5ynbf6wszmggr0abwifdagrixgnya5vy-bash-5.2-p15/bin/bash HOME=\$TMP
./scripts/build.sh
/nix/store/5ynbf6wszmggr0abwifdagrixgnya5vy-bash-5.2-p15/bin/bash: line 1: ./scripts/build.sh: cannot execute: required file not found
make: *** [Makefile:6: build] Error 127
```
:confused:
