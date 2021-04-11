From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] proj: 6.3.1 -> 7.2.1 and related updates
Date: Sun, 11 Apr 2021 21:23:53 +0000
Message-ID: <119168.c817374956@nixpkgs.nixlore.dev>
In-Reply-To: <119168@nixpkgs.nixlore.dev>
References: <119168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119168#issuecomment-817374956
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Only failure on macos 10.14 is `merkaartor` and i'm not sure it's related:

```
builder for '/nix/store/sb5vaq0g1qkj0ka62v4q5flmyjcvcb52-merkaartor-0.18.4.drv' failed with exit code 2; last 10 log lines:
  make[2]: [Makefile.Release:6243: install_target] Error 3 (ignored)
  strip /Applications/merkaartor.app/Contents/MacOS/merkaartor
  error: strip: can't open file: /Applications/merkaartor.app/Contents/MacOS/merkaartor (No such file or directory)
  make[2]: [Makefile.Release:6244: install_target] Error 1 (ignored)
  mkdir: cannot create directory '/Applications/merkaartor.app': Permission denied
  make[2]: *** [Makefile.Release:6252: install_translations] Error 1
  make[2]: Leaving directory '/private/tmp/nix-build-merkaartor-0.18.4.drv-0/source/src'
  make[1]: *** [Makefile:55: release-install] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-merkaartor-0.18.4.drv-0/source/src'
  make: *** [Makefile:63: sub-src-install_subtargets] Error 2
```
