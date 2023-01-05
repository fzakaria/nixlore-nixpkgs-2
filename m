From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] lua: use meta.availableOn to pick luajit/lua5_1
Date: Thu, 05 Jan 2023 08:58:13 +0000
Message-ID: <209141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/209141
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Description of changes

This PR has two commits which:

1. Add `powerpc64le-linux` to `luajit.meta.badPlatforms`

2. Use `meta.availableOn` in `top-level/all-packages.nix` to decide    whether or not to use `luajit` as the Lua implementation, instead    of duplicating the logic already present in    `luajit.meta.badPlatforms`

###### Things done

- Built on platform(s)
  - [x] powerpc64le-linux
- [x] Fits [CONTRIBUTING.md](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md).

---
GitHub: https://github.com/NixOS/nixpkgs/pull/209141
base-commit: 19a8a0ad21f9168d358abc36dea35c3a10081fd5
