From: "tfc" <tfc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Console app (and others) freeze when maximized ongnome 43.1 nixos 22.11
Date: Wed, 23 Nov 2022 11:34:26 +0000
Message-ID: <202503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/202503
X-GitHub-Login: tfc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

@NixOS/gnome

I already updated my system to `release-22.11` and it generally works well, but i have one bug so far:

When i maximize apps, some of them freeze when maximized. They don't seem to crash but the window's content visibly freezes.

### Steps To Reproduce
Steps to reproduce the behavior:

1. start gnome `console`
2. maximize by double-clicking the title bar or pressing alt+up
3. type stuff in the shell, observe that the window content is frozen and doesn't show the inputs
4. un-maximize it and see that the app indeed accepted the inputs.

This does not occur with all apps, only some. It also seems to work with `system monitor` most of the time, but `console` is my most reliable reproducer so far.

### Expected behavior

Maximizing an app does not make its window content freeze

### Screenshots

A screenshot of a frozen app would not show anything helpful

### Additional context

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.11 (Raccoon)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.0`
 - channels(root): `"home-manager-21.11.tar.gz, nixos-21.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/202503
