From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME Control Center dies on clicking "View and Customize Shortcuts"
Date: Fri, 26 Aug 2022 15:07:34 +0000
Message-ID: <188404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188404
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
After clicking "View and Customize Shortcuts", Control Center dies. The following error can be seen if launched in terminal:
```console
(gnome-control-center:39317): GLib-GIO-ERROR **: 22:53:41.107: Settings schema 'org.gnome.GPaste' is not installed
```
### Steps To Reproduce
Steps to reproduce the behavior:
1. Launch `gnome-control-center` in terminal
2. Go to keyboard settings
3. Click "View and Customize Shortcuts"

### Expected behavior
The shortcut setting interface should appear.

### Additional context
I've set `programs.gpaste.enable = true` in my NixOS configuration. The error is likely to be related to GPaste, but GPaste works without issues for me so far.

### Notify maintainers

@bobby285271 @hedning @jtojnar @dasj19 @maxeaubrey

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.62, NixOS, 22.11 (Raccoon), 22.11pre403473.b784c5ae63d`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - channels(yes): `""`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188404
