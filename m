From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Abiword crashes when something is copied
Date: Tue, 08 Feb 2022 17:47:23 +0000
Message-ID: <158665@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158665
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Using sway window manager, with xwayland disabled, abiword crashes when something is copied to the clipboard.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install sway, abiword
2. Disable xwayland (I don't know if this is related to the bug)
3. Launch abiword
4. Type "hello" and press Ctrl+A Ctrl+C to copy the word
5. `Aborted (core dumped)`

### Expected behavior
Should not crash.  I tested the same configuration on arch linux and everything's working perfectly

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
[:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.17, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335820.521e4d7d13b"`
 - channels(yc): `"home-manager-21.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/158665
