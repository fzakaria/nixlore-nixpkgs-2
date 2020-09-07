From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc won't bootstrap on aarch64-linux anymore
Date: Mon, 07 Sep 2020 22:21:55 +0000
Message-ID: <97407@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97407
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[GHC boostrap on aarch64](https://hydra.nixos.org/build/126391821) is broken.  I can't see any relevant change (introduced somewhere within #97146), and I can reproduce the segfault on [the shared box](https://github.com/nix-community/aarch64-build-box).   Note that also the newly branched-off 20.09 is affected.

_I'm a bit sorry about letting such a big regression (in terms of package count) to master, but we also wanted to quickly fix the `nixos-unstable` channel and unblock the 20.09 process._
Maintainers: @MarcWeber, @kosmikus, @peti

---
GitHub: https://github.com/NixOS/nixpkgs/issues/97407
