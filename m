From: "alex-tee" <alex-tee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: please don't strip symbols for zrythm
Date: Sun, 12 Dec 2021 10:54:43 +0000
Message-ID: <150403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150403
X-GitHub-Login: alex-tee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The package for zrythm strips symbols so bug reports (which are supposed to include backtraces) don't include backtraces and make it impossible to debug/fix most reported bugs

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install zrythm

### Expected behavior
Have proper backtraces. According to https://nixos.wiki/wiki/Debug_Symbols, `dontStrip = true;` should be added

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Example offending bug report: https://todo.sr.ht/~alextee/zrythm-bug/759

Example bug report with proper backtrace: https://todo.sr.ht/~alextee/zrythm-bug/575

The content of the bug reports is generated automatically by the software and it looks like it fails to generate a backtrace for NixOS

### Notify maintainers
@tshaynik  @magnetophon 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

I don't use nixos so I can't do this sorry

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150403
