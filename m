From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Investigate waf issues
Date: Thu, 10 Aug 2023 22:48:21 +0000
Message-ID: <248425@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248425
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

There are some issues on waf that deserve some study.

`waf` support on cross-compilation is doubtful

### Steps To Reproduce
Steps to reproduce the behavior:
1. Try to build e.g. `pkgsStatic.fomp`
2. Puzzling error message: python not found
3. Propagates Python
4. ld can't link

### Expected behavior

A static fomp

### Screenshots

### Additional context

Found while refactoring waf

https://github.com/NixOS/nixpkgs/pull/243758

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/248425
