From: "mse63" <mse63@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: autossh does not work
Date: Tue, 10 Oct 2023 04:00:17 +0000
Message-ID: <260131@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/260131
X-GitHub-Login: mse63
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Autossh does not seem to be able to ssh to any capacity,

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix-shell -p autossh`
2. `autossh [ip address]`

### Expected behavior
Should ssh into the server and give a shell.

### Resulting behavior
Spits out usage info.

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/81396550/161118af-67d5-4638-89f5-1e1ce9695609)

### Additional context
melsh.net points to my personal DigitalOcean droplet. I am able to ssh into it using just the `ssh` command.

### Notify maintainers
@pSub 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.05 (Stoat), 23.05.4076.8a4c17493e5c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.5`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/260131
