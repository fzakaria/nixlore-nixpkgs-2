From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `nix` >= 2.6.0 will not build on darwin systems
Date: Sat, 29 Jan 2022 08:58:44 +0000
Message-ID: <157201.c1024870492@nixpkgs.nixlore.dev>
In-Reply-To: <157201@nixpkgs.nixlore.dev>
References: <157201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157201#issuecomment-1024870492
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I believe aarch64 darwin is on a very recent version of llvm

Both darwin platforms are on llvm 11.

> I've just confirmed that this problem exists on x86_64-darwin too. I've renamed the issue to reflect this.

I checked and it is the same error for 2.6.0 also so I've renamed the issue again.

2.6.0 on aarch64-darwin also reported in https://github.com/NixOS/nix/issues/6011
_____

https://hydra.nixos.org/project/nix

Apart from some flaky tests the `nix` repo hydra jobset seems to be building >= 2.6.0 and it looks to be using a `nixpkgs` revision from `21.05`?
