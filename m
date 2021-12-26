From: "pinpox" <pinpox@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: kalendar: Segmentation fault on startup
Date: Sun, 26 Dec 2021 22:13:01 +0000
Message-ID: <152284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152284
X-GitHub-Login: pinpox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
The application `kalendar` segfaults on startup.

### Steps To Reproduce
Steps to reproduce the behavior:
1. nix-shell -p kalendar
2. kalendar

### Expected behavior
Application starts

### Additional context
```
~ via ❄  impure (shell)
» kalendar
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
org.kde.pim.akonadicore: Unable to execute akonadi_control, falling back to D-Bus auto-launch
kf.kirigami: Warning: Theme implementations should use Kirigami.BasicThemeDefinition for its root item
kf.kirigami: Failed to find a Kirigami platform plugin
qrc:/ScheduleView.qml:47: TypeError: Cannot read property 'item' of null
qrc:/ScheduleView.qml:77: TypeError: Cannot read property 'firstDayOfMonth' of null
qrc:/DatePicker.qml:27: TypeError: Cannot read property 'startDate' of null
zsh: segmentation fault (core dumped)  kalendar
```
### Notify maintainers
@chuangzhu

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.87, NixOS, 22.05 (Quokka)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5.1`
 - channels(root): `""`
 - channels(pinpox): `"home-manager"`
 - nixpkgs: `/nix/store/293cqgx8pcmkcn9mx5ln6i9nwvxv274r-source````

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152284
