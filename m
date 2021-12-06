From: "sleirsgoevy" <sleirsgoevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4 pulseaudio plugin is terribly broken
Date: Mon, 06 Dec 2021 05:23:41 +0000
Message-ID: <148872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148872
X-GitHub-Login: sleirsgoevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

All hotkeys to adjust/mute volume lag by several minutes.

### Steps to reproduce

1. Install xfce from NixOS 21.11 (services.xserver.desktopManager.xfce.enable)
2. Add PulseAudio plugin to a panel
3. Try to adjust volume using hotkeys

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.333896.a640d8394f3"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148872
