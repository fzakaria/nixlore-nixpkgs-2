From: "natsukium" <natsukium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] bun: 1.0.2 -> 1.0.3
Date: Tue, 26 Sep 2023 01:30:45 +0000
Message-ID: <256950.c1734693511@nixpkgs.nixlore.dev>
In-Reply-To: <256950@nixpkgs.nixlore.dev>
References: <256950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256950#issuecomment-1734693511
X-GitHub-Login: natsukium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 256950` run on x86_64-darwin [1](https://github.com/Mic92/nixpkgs-review)

  1 package failed to build:

- bun

Error log
```
@nix { "action": "setPhase", "phase": "unpackPhase" }
unpacking sources
unpacking source archive /nix/store/l377fw2kwj024yd845zdl7j6m0n1llq8-bun-darwin-x64.zip
source root is bun-darwin-x64
setting SOURCE_DATE_EPOCH to timestamp 1695364451 of file bun-darwin-x64/bun
@nix { "action": "setPhase", "phase": "patchPhase" }
patching sources
@nix { "action": "setPhase", "phase": "installPhase" }
installing
@nix { "action": "setPhase", "phase": "fixupPhase" }
post-installation fixup
checking for references to /private/tmp/nix-build-bun-1.0.3.drv-0/ in /nix/store/x187bxkmmb9255s2xdhhf5s6ns2wfhmv-bun-1.0.3...
patching script interpreter paths in /nix/store/x187bxkmmb9255s2xdhhf5s6ns2wfhmv-bun-1.0.3
rewriting symlink /nix/store/x187bxkmmb9255s2xdhhf5s6ns2wfhmv-bun-1.0.3/bin/bunx to be relative to /nix/store/x187bxkmmb9255s2xdhhf5s6ns2wfhmv-bun-1.0.3
@nix { "action": "setPhase", "phase": "postPatchelf" }
postPatchelf
/nix/store/p6q915kcv5q3kgq2d1ilmjcsg3jgf9zh-stdenv-darwin/setup: line 1607:  7217 Illegal instruction: 4  SHELL="bash" $out/bin/bun completions $completions_dir
```
