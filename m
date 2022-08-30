From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: locale not found at init
Date: Tue, 30 Aug 2022 17:49:30 +0000
Message-ID: <188998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188998
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

I'm using nixos-unstable. This is my config https://github.com/tfmoraes/nixoscfg/. In the last two updates this error message is showing at init to me:

```
stage-1-init: [Tue Aug 30 17:36:22 UTC 2022] /init: line 267: locale: not found
```

But the system is running ok.

### Steps To Reproduce
Steps to reproduce the behavior:
1. I'm using this config https://github.com/tfmoraes/nixoscfg
2. `nixos-rebuild --flake '.#' --use-remote-sudo switch`
3. reboot

### Expected behavior

Not show that message

### Additional context
I'm using `luks` and `btrfs`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.4, NixOS, 22.11 (Raccoon), 22.11.20220828.a63021a`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/etc/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188998
