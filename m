From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/5] unfs3: 0.9.22 -> 0.10.0
Date: Thu, 21 Jul 2022 07:58:40 +0000
Message-ID: <182309@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182309
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

Unbreak `unfs3`.  They [merged the migration to `libtirpc`](https://github.com/unfs3/unfs3/pull/17) in 2022-May but didn't tag 0.10.0 until 2022-Oct.

The sourceforge page from which we previously were downloading the source code has a `<meta http-equiv>` redirect pointing to `unfs3.github.io`, so it is safe to assume that the migration to that particular github account was intended by whoever controlled the place from which we were previously getting the source code.

I'm using this on a daily basis, although in a mostly-reads few-writes use case.

###### Things done

- Built on platform(s)
  - [X] x86_64-linux
  - [x] powerpc64le-linux
  - [x] mips64el-linux
  - [x] aarch64-linux
- [X] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182309
base-commit: 2e9fa7f5285888dca29f39af64e2a89aa2cf90c3
