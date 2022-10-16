From: "sg2002" <sg2002@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: KDE partition manager does not work
Date: Sun, 16 Oct 2022 14:41:02 +0000
Message-ID: <196280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196280
X-GitHub-Login: sg2002
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
KDE Partition Manager runs but it does not show any disks and nothing inside of its GUI works.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install partition-manager package.
2. Run it under a normal user or a superuser.

### Expected behavior
It should work.

### Additional context
Here's the command line output when you run partitionmanager, maybe something in it is relevant:
```
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
QStandardPaths: XDG_RUNTIME_DIR not set, defaulting to '/tmp/runtime-root'
Loaded backend plugin:  "pmsfdiskbackendplugin"
Installation might be wrong, we can't locate `org.kde.kpmcore.externalcommand.policy` on the polkit actions folder.
Please check if your Installation is on a different prefix and copy it to /usr/share/polkit-1/actions
That's specified for your distro. Since this is distro specific, you need to look at your distribution documentation.
QWidget::setMinimumSize: (MessageWidgetDock/QDockWidget) Negative sizes (0,-1) are not possible
QWidget::setMaximumSize: (MessageWidgetDock/QDockWidget) Negative sizes (0,-1) are not possible

```
### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.68, NixOS, 22.05 (Quokka), 22.05.3632.78a37aa630f`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196280
