From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] picom: 8.1 -> 8.2
Date: Fri, 06 Nov 2020 23:09:10 +0000
Message-ID: <103045.c723339811@nixpkgs.nixlore.dev>
In-Reply-To: <103045@nixpkgs.nixlore.dev>
References: <103045@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/103045#issuecomment-723339811
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 103045` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- picom (compton)
```
  Found ninja-1.10.1 at /nix/store/lm4rgsn0bl1pd6p31ibzz20y046clcma-ninja-1.10.1/bin/ninja
  Using 'STRIP' from environment with value: 'strip'
  Using 'STRIP' from environment with value: 'strip'
  meson: enabled parallel building
  building
  build flags: -j8 -l8
  [0/28] Compiling C object src/picom.p/picom.c.oninja: fatal: posix_spawn: No such file or directory
cannot build derivation '/nix/store/21fybzvrwzc7jdvyclv00vsfyhf0rn70-env.drv': 1 dependencies couldn't be built
```
