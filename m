From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [21.11] qemu: add patch for fixing IO errors
Date: Tue, 22 Feb 2022 10:08:50 +0000
Message-ID: <161345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161345
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
This is only for 21.11, as unstable has qemu 6.2.0 which already
includes this fix.


###### Things done

- [x] Ran NixOS test mutable-users
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/161345
base-commit: 491ad20776074706da6befe0cb8334f2df23fc00
