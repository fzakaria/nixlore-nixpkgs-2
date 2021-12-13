From: "onny" <onny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Firefox on wayland fails to render ui popups
Date: Mon, 13 Dec 2021 16:02:56 +0000
Message-ID: <150557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/150557
X-GitHub-Login: onny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Permission popups doesn't show up when Firefox is using Wayland backend on Sway

### Steps To Reproduce
Steps to reproduce the behavior:
1. GDK_BACKEND=wayland firefox https://addons.mozilla.org/en-US/firefox/addon/screenshot-go
2. Click on "Add to Firefox"
3. Popup does not appear but is requested

### Expected behavior
Popup should appear

### Screenshots
![image](https://user-images.githubusercontent.com/757752/145845438-94430ea7-9c9e-43d3-9dce-bf3e8344c612.png)

### Additional context
Popup shows up when runnign Firefox with `GDK_BACKEND=x11 firefox`.

- Firefox v. 95
- Sway v. 1.6.1

### Notify maintainers
@eelco @lovesegfault @hexa

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11.334247.573095944e7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/150557
