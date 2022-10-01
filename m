From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] openssl: cherry-pick upstream fix for for mips64*-linux-*abin32
Date: Sat, 01 Oct 2022 04:19:20 +0000
Message-ID: <193843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/193843
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This cherry-picks a fix for mips64*-linux-*abin32 which is [merged upstream](https://github.com/openssl/openssl/pull/19320#issuecomment-1264776731) as:

- https://github.com/openssl/openssl/commit/01b533540a555fc3a9eee4957c3feec1168cd709 in openssl-1.1.1
- https://github.com/openssl/openssl/commit/9f0867da4cbf77ed642717b5e703e09ab2c087a0 in openssl-3.0

###### Things done

- Built on platform(s)
  - [x] mips64-linux-gnuabin32
- [x] Tested compilation of a package that depends on this change: `curl`
- [x] Tested basic functionality of `curl`
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/193843
base-commit: 5a199b93eb9811d287277d6a91dc15f9d93d0ead
