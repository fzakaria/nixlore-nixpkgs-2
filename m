From: "Majiir" <Majiir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] zfs: add armv7 to supported platforms
Date: Tue, 22 Aug 2023 03:31:08 +0000
Message-ID: <250662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/250662
X-GitHub-Login: Majiir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Description of changes

`zfs` was restricted to a set of platforms in https://github.com/NixOS/nixpkgs/pull/194148. That platform list isn't quite right: ZFS builds for `armv7l-linux`, for example.

## Things done

- Built on platform(s)
  - [x] x86_64-linux
  - [ ] armv7l-linux (cross)
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/250662
base-commit: 4b1fe40ce001df59728ad130f371d01fc26ad6bd
