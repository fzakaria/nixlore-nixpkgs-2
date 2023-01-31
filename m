From: "baronleonardo" <baronleonardo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cinnamon - multiple bugs
Date: Tue, 31 Jan 2023 06:18:36 +0000
Message-ID: <213728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/213728
X-GitHub-Login: baronleonardo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I have 2 clear bugs for cinnamon that I can't find a way to solve
1- `cinnamon-looking-glass` not working due to missing of `pyinotify`
2- `calendar applet` doesn't show events due to missing of `EDataServer`

both of the issues related to `cinnamon-common`

### Steps To Reproduce
Steps to reproduce the behavior:
1. `services.xserver.desktopManager.cinnamon.enable = true;` in Configuration.nix
2. run any of the bugged apps

### Notify maintainers
@bobby285271 
@mkg20001 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2117.22c4a7a4796`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/213728
