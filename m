From: "daedric" <daedric@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: telegram-desktop segfault
Date: Fri, 28 Apr 2023 17:49:03 +0000
Message-ID: <228763@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228763
X-GitHub-Login: daedric
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
`telegram-desktop` segfault at startup.
`.telegram-desktop-wrapped` works.

### Steps To Reproduce
Steps to reproduce the behavior:
```sh
$> nix-shell -p telegram-desktop
$> telegram-desktop
Segmentation fault (core dumped)
```

### Additional context
```
gdb /nix/store/272vd6askfkmhyyllns95ds96lbrfr46-telegram-desktop-4.8.1/bin/telegram-desktop
GNU gdb (GDB) 13.1
[...]
BFD: warning: /nix/store/272vd6askfkmhyyllns95ds96lbrfr46-telegram-desktop-4.8.1/bin/telegram-desktop has a section extending past end of file
"/nix/store/272vd6askfkmhyyllns95ds96lbrfr46-telegram-desktop-4.8.1/bin/telegram-desktop": not in executable format: file format not recognized
```

### Notify maintainers
@K900 because you're the last to update it and @NickCao because you're the one referenced :)

### Metadata
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.25, NixOS, 23.05 (Stoat), 23.05.20230426.d6b863f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228763
