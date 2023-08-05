From: "devvythelopper" <devvythelopper@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish shell autocomplete error for zfs
Date: Sat, 05 Aug 2023 07:30:29 +0000
Message-ID: <247290@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247290
X-GitHub-Login: devvythelopper
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

when using zfs autocomplete in the fish shell, one tends to get an error: `_: cannot overwrite read-only variable` which totally messes up the shell's contents. There is a fish-shell issue concerning this, in which a fix is described (https://github.com/fish-shell/fish-shell/issues/9705), which consists of simply overwriting the buggy `/usr/share/fish/functions/__fish_is_zfs_feature_enabled.fish`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use fish
2. use zfs command triggering autocomplete

### Expected behavior
No error.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247290
