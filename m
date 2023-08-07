From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Emacs 29 breaks many packages
Date: Mon, 07 Aug 2023 01:49:13 +0000
Message-ID: <247627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247627
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The title is self-explicative. When the default Emacs is set to 29, some packages don't build.

### Steps To Reproduce

1. set default Emacs handles to their 29 versions
2. try to build neomutt
3. look and admire

### Expected behavior

A seamless installation.

### Additional context

Reports by @\FlorianFranzen [^1] and @\miangraham [^2]

[^1] https://github.com/NixOS/nixpkgs/pull/246203#issuecomment-1666598095
[^2] https://github.com/NixOS/nixpkgs/pull/247357#issuecomment-1666805334

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/247627
