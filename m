From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BUG: KDE Plasma Settings Info Center doesn't find the qdbus binary where it expects it to be
Date: Wed, 25 Jan 2023 07:39:42 +0000
Message-ID: <212549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/212549
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE Plasma Settings Info Center doesn't find the qdbus binary where it expects it to be. Getting the following error as shown in the attached screenshot

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install nixos-22.11 with KDE
2. Open Settings > About this System > Show more information
3. Navigate to Graphics > Window Manager

### Expected behavior
Showing valid output

### Screenshots
![image](https://user-images.githubusercontent.com/7412443/214505825-473a4655-354d-4fd5-8c29-f606259c8553.png)

### Additional context
The solution requires updating the package to point to the right location for the binary. The corresponding discussion on the Discord is [here](https://discord.com/channels/568306982717751326/570351749848891393/1067700119937491024) where community members helped pinpoint the issue

### Notify maintainers

### Metadata
```console
[saikat@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.89, NixOS, 22.11 (Raccoon), 22.11.1876.339fc3dcc98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/212549
