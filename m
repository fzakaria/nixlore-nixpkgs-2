From: "MaxMatti" <MaxMatti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Icons in Telegram Desktop pixelated when using display scaling in KDE
Date: Sun, 25 Jun 2023 19:20:26 +0000
Message-ID: <239814@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239814
X-GitHub-Login: MaxMatti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Icons in Telegram Desktop pixelated when using display scaling in KDE

### Steps To Reproduce
Steps to reproduce the behavior:
1. go to kde display settings, set scaling to 150%
2. reboot for changes to take effect
3. start Telegram Desktop, look at any icon or picture

### Expected behavior
high-res icons used

### Screenshots
![Screenshot_20230625_192245](https://github.com/NixOS/nixpkgs/assets/1584478/ba021ef2-c16d-44eb-ad91-a318ab1c6021)

### Additional context
Starting Telegram by running `QT_SCREEN_SCALE_FACTORS='' telegram-desktop` in a terminal fixes this. Not sure if putting that into the .desktop-file is your preferred fix or just a workaround. By default the variable is set to `eDP-1=1.5;HDMI-1=1.5;DP-1=1.5;DP-2=1.5;DP-3=1.5;DP-4=1.5;DP-5=1.5;` on my system, likely by KDE.

### Notify maintainers

@NickCao

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.6, NixOS, 23.11 (Tapir), 23.11pre497285.3ae20aa58a6`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos, nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/239814
