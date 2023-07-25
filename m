From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: blackbox-terminal: confirmation dialog for closing a tab or window when there are running commands doesn't work
Date: Tue, 25 Jul 2023 05:22:12 +0000
Message-ID: <245310@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245310
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Basically, it doesn't ever appear. Tabs or windows can be closed without giving any kind of confirmation.

### Steps To Reproduce
Steps to reproduce the behavior:
1. open htop for example
2. close tab or window
3. it just closes

### Expected behavior
It should show a dialog to ask the user whether they want to close the window because there's running processes still

### Notify maintainers
@chuangzhu 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.13, NixOS, 23.11 (Tapir), 23.11.20230722.12303c6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245310
