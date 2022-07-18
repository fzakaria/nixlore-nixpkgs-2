From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos/hedgedoc: missing git ("command not found")
Date: Mon, 18 Jul 2022 21:39:44 +0000
Message-ID: <182016@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182016
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The NixOS module for hedgedoc seems to be missing git as input for the service:
```
$ nix-build ./nixos/tests/hedgedoc.nix
[...]
hedgedocSqlite # [   29.061908] hedgedoc[616]: /bin/sh: line 1: git: command not found
[...]
```
### Additional context
The service doesn't indicate the severity of missing git -- it seems to continue unaffected. But it is worrying to see such log messages.

### Notify maintainers

@WilliButz

### Metadata
nixpkgs master branch (commit 31997025a4d59f09a9b4c55a3c6ff5ade48de2d6).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182016
