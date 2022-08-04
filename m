From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] stdenv: extendMkDerivationArgs: support mkDerivation (_: ...) from #119942
Date: Thu, 04 Aug 2022 00:14:30 +0000
Message-ID: <185077@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/185077
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

I've had this in my local tree for almost two months now; I kinda assumed somebody else would've been forced to merge a similar fix by now but I guess not.  Having to make this fix after a rebase was how I discovered the new pass-a-function-to-`mkDerivation` feature!

###### Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [x] aarch64-linux
  - [x] powerpc64le-linux
  - [x] mips64el-linux
- [x] Tested compilation of ~~all~~ many packages that depend on this change
- [x] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/185077
base-commit: 7b5ac19d7b5f6e029001b101cab7b73b7a45ed71
