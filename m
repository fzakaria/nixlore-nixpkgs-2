From: "league" <league@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] clips: 6.30 -> 6.31
Date: Wed, 20 Jan 2021 14:55:30 +0000
Message-ID: <109914.c763673355@nixpkgs.nixlore.dev>
In-Reply-To: <109914@nixpkgs.nixlore.dev>
References: <109914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/109914#issuecomment-763673355
X-GitHub-Login: league
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I started to look into this, but after fixing the URL and hash, it doesn't compile – I guess because they moved things around. Don't have time to look further right now but I can investigate in a day or two.

```
nix-repl> :b pkgs.callPackage ./default.nix {}
builder for '/nix/store/h542vjk59csmcmpji4q0j61dq5iwdrhg-clips-6.31.drv' failed with exit code 2; last 10 log lines:
  source root is clips_core_source_631
  setting SOURCE_DATE_EPOCH to timestamp 1562107028 of file clips_core_source_631/readme.txt
  patching sources
  configuring
  no configure script, doing nothing
  building
  make: Entering directory '/build/clips_core_source_631/core'
  make: ../makefiles/makefile.gcc: No such file or directory
  make: *** No rule to make target '../makefiles/makefile.gcc'.  Stop.
  make: Leaving directory '/build/clips_core_source_631/core'
[0 built (1 failed), 0.0 MiB DL]
error: build of '/nix/store/h542vjk59csmcmpji4q0j61dq5iwdrhg-clips-6.31.drv' failed
```
