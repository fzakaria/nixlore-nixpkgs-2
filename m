From: "drperceptron" <drperceptron@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `.../vim-plugins/update.py` assumes experimental feature `nix-command` is enabled
Date: Sat, 08 Jan 2022 08:00:42 +0000
Message-ID: <153960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/153960
X-GitHub-Login: drperceptron
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When attempting to add a Vim plugin, `update.py` fails.

### Steps To Reproduce
1. `cd pkgs/misc/vim-plugins`
2. Run `./update.py`
```
...
error: experimental Nix feature 'nix-command' is disabled; use '--extra-experimental-features nix-command' to override
```

### Expected behavior
It updates `generated.nix` without error.

### Additional context
I believe previous developers have this feature enabled in their system/user Nix configuration.

### Notify maintainers
@figsoda

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.89, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(zxcv): `""`
 - channels(root): `"nixos-21.11.335037.e67c94a1adb"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/153960
