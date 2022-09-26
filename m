From: "applePrincess" <applePrincess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodePackages.gatsby-cli fails to build on aarch64-darwin
Date: Mon, 26 Sep 2022 15:49:34 +0000
Message-ID: <180899.c1258249730@nixpkgs.nixlore.dev>
In-Reply-To: <180899@nixpkgs.nixlore.dev>
References: <180899@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/180899#issuecomment-1258249730
X-GitHub-Login: applePrincess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build failed on x86_64-linux (nixos).
`nix build .#nix build .#nodePackages.gatsby-cli` at the commit 2a48d5921115733b840e651b843a3c7c515db582 (which was HEAD in master)

And I see
```
> lmdb@2.5.3 install /nix/store/irv27gci5q80v0za39sxqd21w2k5xfak-gatsby-cli-4.23.0/lib/node_modules/gatsby-cli/node_modules/lmdb
> node-gyp-build-optional-packages

sh: line 1: node-gyp-build-optional-packages: command not found
npm ERR! code ELIFECYCLE
npm ERR! syscall spawn
npm ERR! file sh
npm ERR! errno ENOENT
npm ERR! lmdb@2.5.3 install: `node-gyp-build-optional-packages`
npm ERR! spawn ENOENT
npm ERR!
npm ERR! Failed at the lmdb@2.5.3 install script.
npm ERR! This is probably not a problem with npm. There is likely additional logging output above.

npm ERR! A complete log of this run can be found in:
npm ERR!     /build/.npm/_logs/2022-09-26T15_45_02_030Z-debug.log
```

from the build log.
