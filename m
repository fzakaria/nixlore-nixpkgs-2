From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] setserial: fix cross compilation
Date: Wed, 20 Jul 2022 04:19:51 +0000
Message-ID: <182169@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/182169
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

The setserial derivation uses nroff at compile time, so groff should be a nativeBuildDependencies.

###### Things done

- Built on platform(s)
  - [X] mips64el-linux, cross from x86_64-darwin
- [ ] Tested basic functionality of all binary files (usually in `./result/bin/`)
- [X] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/182169
base-commit: ee480d0711d8dcc029f8592f8f7460db4a875496
