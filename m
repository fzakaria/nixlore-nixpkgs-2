From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't run bottom when installing through home-manager
Date: Tue, 10 Oct 2023 20:24:50 +0000
Message-ID: <260285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260285
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing bottom using home-manager does not work. I am not able to execute it by typing 'bottom' in terminal.

### Steps To Reproduce
Steps to reproduce the behavior:
1. install bottom using home manager

### Expected behavior
It should install bottom.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Using nix-env -iA installs bottom perfectly but using home manager is not installing bottom for some reason or at least I am not able to run bottom by typing bottom in terminal. It says package not installed.
My dotfile link in case if it's just a me problem. https://github.com/MobSenpai/dotfiles/blob/main/home/yashraj/shared/shell/cli.nix#L11

### Notify maintainers

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.5, NixOS, 23.11 (Tapir), 23.11.20230925.6500b45`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - nixpkgs: `/nix/store/i6hq63805y784dml4j8pgkrz3lryxzld-source`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260285
