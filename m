From: "Twiggeh" <Twiggeh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: keyd doest start deamon it appears
Date: Mon, 18 Sep 2023 08:05:37 +0000
Message-ID: <255838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255838
X-GitHub-Login: Twiggeh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After installing the keyd package there is no systemd service running. I am sorry if this is the intended behavior, but it seemed weird to me.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add keyd to your system
2. sudo systemctl status keyd // not found

### Expected behavior
The deamon / service to be started & enabled on system startup

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers
@peterhoeg

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.5.3, NixOS, 23.11 (Tapir), 23.11.20230915.bdc382d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(albert): `""`
 - channels(root): `"home-manager, nixos, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/255838
