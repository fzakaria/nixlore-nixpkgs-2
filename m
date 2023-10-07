From: "KiaraGrouwstra" <KiaraGrouwstra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus-open-any-terminal appears not to create relevant schemas
Date: Sat, 07 Oct 2023 14:35:04 +0000
Message-ID: <259586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259586
X-GitHub-Login: KiaraGrouwstra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
this package for me seemed to not yet work out of the box as-is

### Steps To Reproduce
Steps to reproduce the behavior:
1. install `nautilus-open-any-terminal`
2. try running e.g. `gsettings set com.github.stunkymonkey.nautilus-open-any-terminal terminal alacritty` as per [repo instructions](https://github.com/Stunkymonkey/nautilus-open-any-terminal#via-command-line)
3. encounter error:
> No such schema “com.github.stunkymonkey.nautilus-open-any-terminal”

### Expected behavior
schemas are handled as per [`postInstall` script](https://github.com/NixOS/nixpkgs/blame/9b25ba863c1751d8d1acbadd16ba70ee4fb5427c/pkgs/tools/misc/nautilus-open-any-terminal/default.nix#L51C32-L51C54)

### Screenshots
n/a

### Additional context
n/a

### Notify maintainers

@stunkymonkey 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.55, NixOS, 23.11 (Tapir), 23.11.20231006.fea7f3f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.17.0`
 - channels(kiara): `"home-manager"`
 - channels(root): `"home-manager, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/259586
