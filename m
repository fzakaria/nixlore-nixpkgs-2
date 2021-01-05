From: "est31" <est31@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: klipper settings have no effect
Date: Tue, 05 Jan 2021 03:47:10 +0000
Message-ID: <108451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108451
X-GitHub-Login: est31
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**

klipper is KDE's clipboard manager. It has a config menu reachable by right clicking its tray icon. I want the primary (middle click/selection) clipboard to be different from the normal one (ctrlc/ctrlv). In order to set this, I have un-checked the "Inhalt on Zwischenablage und aktueller Auswahl angleichen" checkbox in the menu.

![Screenshot_20210105_043445](https://user-images.githubusercontent.com/8872119/103603636-5d19ae80-4f0f-11eb-8db4-30229c47ffca.png)

The setting is not included in `~/.config/klipperrc` but I believe this is no problem as it's the default:

```
[General]
KeepClipboardContents=false
MaxClipItems=1
Version=5.18.5
```

If I check the checkbox, a line appears in the file.

My issue is: enabling the checkbox has no effect. It still equalizes both the primary and normal clipboard.

**Notify maintainers**

Ones I could find in [plasma's default.nix](https://github.com/NixOS/nixpkgs/blob/e065200fc90/pkgs/desktops/plasma-5/default.nix): @ttuegel @nyanloutre

**Metadata**
Nix OS version: `20.09.2405.e065200fc90`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/108451
