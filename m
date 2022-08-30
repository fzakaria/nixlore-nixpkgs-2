From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Plasma Wayland does not find colord
Date: Tue, 30 Aug 2022 16:16:49 +0000
Message-ID: <188991@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188991
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Set `services.colord.enable = true;`
2. Log into a plasmawayland session
3. Open System Settings, go to Color Corrections

### Expected behavior
System Settings lets me calibrate displays.

### Actual behavior
Calibration is disabled with an error message saying "You need Gnome Color Management installed in order to calibrate devices"

### Additional context
This was working fine with X11 a year ago when I still had a working X11 session, not sure if that side of things is broken now.

### Notify maintainers
@ttuegel @nyanloutre

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.19.2, NixOS, 22.11 (Raccoon), 22.11.git.33a37dcd401`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(root): `"nixos"`
 - channels(user): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188991
