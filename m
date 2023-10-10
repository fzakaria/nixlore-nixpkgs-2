From: "mobsenpai" <mobsenpai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: path '/nix/store/52k8rqihijagzc2lkv17f4lw9kmh4ki6-gnugrep-3.11-info' is not valid
Date: Tue, 10 Oct 2023 20:32:59 +0000
Message-ID: <260288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260288
X-GitHub-Login: mobsenpai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
This is the error I am having after latest 'nix flake update' and then 'sudo nixos-rebuild switch --flake ...'
```
error: path '/nix/store/52k8rqihijagzc2lkv17f4lw9kmh4ki6-gnugrep-3.11-info' is not valid
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. nix flake update
2. sudo nixos-rebuild switch --flake .#acer

### Expected behavior
nixos-rebuild should succeed without error

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
This happened with me around one week ago, and then I had to revert back to previous update. I thought if would be fixed in the new updates but even now I am not able to build. Please help!
my dotfile: https://github.com/MobSenpai/dotfiles.git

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
GitHub: https://github.com/NixOS/nixpkgs/issues/260288
