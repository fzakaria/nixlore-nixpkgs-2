From: "zibertszn" <zibertszn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: fish doesn't setting as default shell
Date: Sat, 23 Jul 2022 16:58:36 +0000
Message-ID: <182608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/182608
X-GitHub-Login: zibertszn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
insert this in configuration.nix
```nix
programs.fish.enable = true;
  
  users = {
    # ...
    defaultUserShell = "/run/current-system/sw/bin/fish";
    # ...
  };
```
### Expected behavior
when i open terminal there is a bash shell

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
- system: `"x86_64-linux"`
 - host os: `Linux 5.15.55, NixOS, 22.05 (Quokka), 22.05.1806.e732e1fdbf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/182608
