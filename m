From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pop-shell features missing
Date: Fri, 21 Jan 2022 09:07:43 +0000
Message-ID: <156033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156033
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
In `pop-shell`'s tray menu the options "Floating Window Exceptions" & "Active Hint Color" don't work.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install & enable pop-shell in GNOME (Wayland).
2. open pop-shell's tray menu and try clicking the mentioned options.

### Expected behavior
Further dialogs should open for the respective features.

### Notify maintainers
@genofire

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
- system: `"x86_64-linux"`
- host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
- multi-user?: `yes`
- sandbox: `yes`
- version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
- nixpkgs: `/nix/store/1q3bx2vjp4afq1wglhxgva9rhs69k8ri-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156033
