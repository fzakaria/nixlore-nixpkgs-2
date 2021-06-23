From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_idris2:_0.3.0_=E2=86=92_0.4.0?=
Date: Wed, 23 Jun 2021 20:13:41 +0000
Message-ID: <127948.c867126982@nixpkgs.nixlore.dev>
In-Reply-To: <127948@nixpkgs.nixlore.dev>
References: <127948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127948#issuecomment-867126982
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macos 10.15:

```
builder for '/nix/store/fnf5r8wb5dyamszhhfyvszj28vhg0v4s-idris2-0.4.0.drv' failed with exit code 2; last 10 log lines:
  make[1]: Entering directory '/private/tmp/nix-build-idris2-0.4.0.drv-0/source'
  make -C libs/prelude IDRIS2=/private/tmp/nix-build-idris2-0.4.0.drv-0/source/build/exec/idris2 IDRIS2_PATH="/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/prelude/build/ttc:/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/base/build/ttc:/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/contrib/build/ttc:/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/network/build/ttc:/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/test/build/ttc"
  make[2]: Entering directory '/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/prelude'
  /private/tmp/nix-build-idris2-0.4.0.drv-0/source/build/exec/idris2 --build prelude.ipkg
  /private/tmp/nix-build-idris2-0.4.0.drv-0/source/build/exec/idris2: line 11: zsh: command not found
  make[2]: *** [Makefile:2: all] Error 127
  make[2]: Leaving directory '/private/tmp/nix-build-idris2-0.4.0.drv-0/source/libs/prelude'
  make[1]: *** [Makefile:71: prelude] Error 2
  make[1]: Leaving directory '/private/tmp/nix-build-idris2-0.4.0.drv-0/source'
  make: *** [Makefile:200: bootstrap] Error 2
```
