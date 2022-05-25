From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] go_1_18: fix pkgsCross.raspberryPi.pkgsBuildHost.go_1_18
Date: Wed, 25 May 2022 21:08:08 +0000
Message-ID: <174612.c1137849873@nixpkgs.nixlore.dev>
In-Reply-To: <174612@nixpkgs.nixlore.dev>
References: <174612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174612#issuecomment-1137849873
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

there's this test warning though 
```
390⋮    │/nix/store/2b99rpx8zwdjjqkrvk7kqgn9mxhiidjy-binutils-2.38/bin/ld: cannot find -lc: No such file or directory
 391⋮    │collect2: error: ld returned 1 exit status
 392⋮    │No support for static linking found (lacks libc.a?), skip cgo static linking test.
```
