From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tinycc: 0.9.27 -> unstable-2021-10-09
Date: Mon, 11 Oct 2021 00:16:10 +0000
Message-ID: <141201.c939581181@nixpkgs.nixlore.dev>
In-Reply-To: <141201@nixpkgs.nixlore.dev>
References: <141201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141201#issuecomment-939581181
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cross-compiling doesn't work
will try to fix that
`nix build ".#pkgsCross.raspberryPi.tinycc"` 
```
tcc-armv6l-unknown-linux-gnueabihf-unstable> /nix/store/wadmyilr414n7bimxysbny876i2vlm5r-bash-5.1-p8/bin/bash: line 1: cc: command not found
tcc-armv6l-unknown-linux-gnueabihf-unstable> make: *** [Makefile:245: tcc.o] Error 127
```
