From: "haizaar" <haizaar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kipi plugins are missing from Gwenview
Date: Tue, 25 Jul 2023 05:56:17 +0000
Message-ID: <245319@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/245319
X-GitHub-Login: haizaar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE comes with KIPI plugins that are available through Gwenview.
I [see](https://github.com/NixOS/nixpkgs/blob/nixos-23.05/pkgs/applications/kde/gwenview.nix) that gwenview is built with kipi-plugin however the plugins menu entry is missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch gwenview
2. Go to 3-bar menu on the right -> "More"
3. Observe that "Plugins" menu entry is missing
![Screenshot_20230725_155128](https://github.com/NixOS/nixpkgs/assets/58201/6f1a4084-477c-48d6-af61-e464990603ea)


### Expected behavior
The "Plugins" menu should be present as described here: https://apps.kde.org/kipi_plugins/
![image](https://github.com/NixOS/nixpkgs/assets/58201/08c579a9-0f1a-4f89-9046-3a3d7f4a8dcd)

### Notify maintainers
@ttuegel 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.37, NixOS, 23.05 (Stoat), 23.05.1622.c99004f75fd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"home-manager-23.05.tar.gz, nixos-23.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/245319
