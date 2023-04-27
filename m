From: "asininemonkey" <asininemonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Bug: gnomeExtensions.extension-list - GLib.FileError
Date: Thu, 27 Apr 2023 11:04:38 +0000
Message-ID: <228504@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228504
X-GitHub-Login: asininemonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to launch the `extension-list` extension due to the following error:

```console
GLib.FileError: Failed to open file “/run/current-system/sw/share/gnome-shell/extensions/extension-list@tu.berry/schemas/gschemas.compiled”: open() failed: No such file or directory
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `pkgs.gnomeExtensions.extension-list`

### Expected behavior
Extension should just launch without error

### Screenshots
![image](https://user-images.githubusercontent.com/65740649/234843581-f246218a-19b9-4d17-8108-c2569ea48e19.png)

### Additional context
Add any other context about the problem here.

### Notify maintainers
@piegames

### Metadata
```console
 - system: `"aarch64-linux"`
 - host os: `Linux 6.3.0, NixOS, 23.05 (Stoat), 23.05pre478022.d6b863fd9b7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/228504
