From: "MarkGhanz" <MarkGhanz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Telegram desktop does not leave an appindicator in GNOME's top bar
Date: Fri, 02 Jun 2023 03:51:31 +0000
Message-ID: <235512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235512
X-GitHub-Login: MarkGhanz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Given the extension "AppIndicator and KStatusNotifier Item Support" enabled, telegram desktop should leave an indicator in the top bar of GNOME, but it didn't.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Log in to GNOME 44 wayland session.
2. Open telegram.
3. Check if there's an appindicator. 

### Expected behavior
An indicator appears when telegram launches.

### Screenshots
If applicable, add screenshots to help explain your problem.
![Screenshot from 2023-06-01 22-49-00](https://github.com/NixOS/nixpkgs/assets/104331300/cc7aa560-df54-448b-8b71-8a8855525800)

### Additional context
I tried both `telegram-desktop` and `tdesktop` in `configuration.nix`.

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.3.5, NixOS, 23.05 (Stoat), 23.05.20230531.3a70dd9`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos-23.05, nixos-unstable"`
 - channels(karm2): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/235512
