From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] U-Boot: Adds Orange Pi Zero build
Date: Wed, 24 Feb 2021 18:37:41 +0000
Message-ID: <113556.c785286846@nixpkgs.nixlore.dev>
In-Reply-To: <113556@nixpkgs.nixlore.dev>
References: <113556@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/113556#issuecomment-785286846
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unless ofborg has had a feature added to automatically use cross-compiling for armv7, it shouldn't be successful in starting the build for an armv7 u-boot.

Verified that it built, just in case. But this is upstream u-boot, and as usual, with the upstream u-boot if it is in the repo, and builds, it is extremely likely to just work.

```
 $ nix-build -A pkgsCross.armv7l-hf-multiplatform.ubootOrangePiZero
```
