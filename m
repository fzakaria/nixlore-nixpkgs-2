From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: dvorak keymap test fails
Date: Thu, 22 Dec 2022 00:18:48 +0000
Message-ID: <207181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207181
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The dvorak test is failing.

### Steps To Reproduce

Build https://hydra.nixos.org/build/202787191

Copy of the log 
[4gfnq33lz3i8g6qyq9a64491s984p8wz-vm-test-run-keymap-dvorak.drv.txt](https://github.com/NixOS/nixpkgs/files/10282601/4gfnq33lz3i8g6qyq9a64491s984p8wz-vm-test-run-keymap-dvorak.drv.txt)


### Expected behavior

Dvorak works, test works, channel progresses.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context


### Notify maintainers

Test has no maintainers.

```
nix-repl> nixosTests.keymap.dvorak.meta.maintainers
[ ]
```

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
output here
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/207181
