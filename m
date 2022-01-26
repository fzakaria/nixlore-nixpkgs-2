From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Shell is slow to start
Date: Wed, 26 Jan 2022 10:34:14 +0000
Message-ID: <156830@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/156830
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After logging in in GDM and starting GNOME (Wayland), the screen has a grey color (same as the GDM background), and I can't move the cursor. This lasts about 30s-1m until I get to the Shell and everything works. I also can't switch TTYs during that time.

I'm not sure if this is caused by GDM or Shell, and honestly I'm not sure where to start looking. I didn't find related errors in `journalctl` or `dmesg`.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Choose GNOME session in GDM
2. Log in

### Expected behavior
The desktop should be immediately available, like it usually is.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
GNOME version 41.2
Nixpkgs rev: `f3d9d4bd898cca7d04af2ae4f6ef01f2219df3d6`

### Notify maintainers

@NixOS/gnome

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
› nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.0, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.6.0pre20211217_6e6e998`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/156830
