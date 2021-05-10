From: "expipiplus1" <expipiplus1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picoscope: init at 6.14.44-4r5870
Date: Mon, 10 May 2021 11:55:38 +0000
Message-ID: <122160.c836605432@nixpkgs.nixlore.dev>
In-Reply-To: <122160@nixpkgs.nixlore.dev>
References: <122160@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122160#issuecomment-836605432
X-GitHub-Login: expipiplus1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~Gave your version a try (to base my picoscope 7 package from) but it seems to have bitrotted a little. gtk-sharp-2.0 doesn't build with mono6, and if I switch to mono5:~ Fixed

```
❯ nb -A picoscope
trace: Warning: `stdenv.lib` is deprecated and will be removed in the next release. Please use `lib` instead. For more information see https://github.com/NixOS/nixpkgs/issues/108938
these derivations will be built:
  /nix/store/377hylr9dflgrlsba4k4jfy7kvklj20a-picoscope-6.14.17-4r544.drv
building '/nix/store/377hylr9dflgrlsba4k4jfy7kvklj20a-picoscope-6.14.17-4r544.drv'...
unpacking sources
unpacking source archive /nix/store/6yky9rbmxls8k9c0bzdzi887j0l4q35g-picoscope_6.14.17-4r544_all.deb
source root is .
setting SOURCE_DATE_EPOCH to timestamp 1582531487 of file ./usr/share/menu/picoscope
patching sources
configuring
no configure script, doing nothing
building
no Makefile, doing nothing
glibPreInstallPhase
installing
share
install: omitting directory 'usr/share/'
builder for '/nix/store/377hylr9dflgrlsba4k4jfy7kvklj20a-picoscope-6.14.17-4r544.drv' failed with exit code 1
error: build of '/nix/store/377hylr9dflgrlsba4k4jfy7kvklj20a-picoscope-6.14.17-4r544.drv' failed
```
