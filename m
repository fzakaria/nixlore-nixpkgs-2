From: "FractalGeodes" <FractalGeodes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: discord: Discord with OpenASAR fails to show title bar
Date: Sun, 11 Jun 2023 00:03:05 +0000
Message-ID: <237129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/237129
X-GitHub-Login: FractalGeodes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Discord from nixpkgs with OpenASAR overridden on top the title bar is missing

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Discord with OpenASAR enabled
2. Launch Discord
3. Title bar is missing

### Expected behavior
The window has a GTK title bar

### Screenshots
![image](https://github.com/NixOS/nixpkgs/assets/110815694/6d57079a-4797-437f-adba-7a5f41257a05)

### Additional context
Using GNOME 44.1 under Wayland

### Notify maintainers
@MP2E @Scrumplex @artturin @infinidoge @jopejoe1

### Metadata
```console
[ringlings@Adylis:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.05 (Stoat), 23.05.730.85bcb95aa83`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05, nixos-unstable, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/237129
