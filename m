From: "skandix" <skandix@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: can't launch discord from rofi
Date: Sun, 30 May 2021 14:34:06 +0000
Message-ID: <124965@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124965
X-GitHub-Login: skandix
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
After the new version from Discord (0.0.15) i'm not able to launch discord from rofi, as its just chrasing

**To Reproduce**
1. rofi -show run
2. Pick Discord in the list
3. Starting to start, and Crashing.

**Expected behavior**
It should spawn discord as normal, and not crash

**Screenshots**
If applicable, add screenshots to help explain your problem.
![discord_not_spawning](https://user-images.githubusercontent.com/2757177/120107167-43982e00-c160-11eb-8d4a-0de13e235bd1.gif)

**Additional context**
Add any other context about the problem here.
- Dump from running discord from rofi. (rofi -show run &> wtf_rofi then choosing Discord.)
```
       │ File: wtf_rofi
───────┼───────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────
   1   │ Discord 0.0.15
   2   │ (node:2818) [DEP0005] DeprecationWarning: Buffer() is deprecated due to security and usability issues. Please use the Buffer.alloc(), Buffer.allocUnsafe(), or Buffer.from() methods instead.
   3   │ Starting app.
   4   │ Starting updater.
   5   │ [Modules] Modules initializing
   6   │ [Modules] Distribution: remote
   7   │ [Modules] Host updates: enabled
   8   │ [Modules] Module updates: enabled
   9   │ [Modules] Module install path: /home/skandix/.config/discord/0.0.15/modules
  10   │ [Modules] Module installed file path: /home/skandix/.config/discord/0.0.15/modules/installed.json
  11   │ [Modules] Module download path: /home/skandix/.config/discord/0.0.15/modules/pending
  12   │ [Modules] No updates to install
  13   │ [Modules] Checking for host updates.
  14   │ [Modules] Host is up to date.
  15   │ [Modules] Checking for module updates at https://discord.com/api/modules/stable/versions.json
  16   │ [Modules] No module updates available.
  17   │
  18   │ (Discord:2818): LIBDBUSMENU-GTK-WARNING **: 15:50:34.001: Unable to create pixbuf data stream: Image type “png” is not supported
  19   │
  20   │ (Discord:2818): LIBDBUSMENU-GTK-WARNING **: 15:50:34.001: Unable to create pixbuf data stream: Image type “png” is not supported
  21   │
  22   │ (Discord:2818): Gtk-WARNING **: 15:50:34.127: Could not load a pixbuf from icon theme.
  23   │ This may indicate that pixbuf loaders or the mime database could not be found.
  24   │ **
  25   │ Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognised image file format (gdk-pixbuf-error-quark, 3)
  26   │ Bail out! Gtk:ERROR:../gtk/gtkiconhelper.c:494:ensure_surface_for_gicon: assertion failed (error == NULL): Failed to load /run/current-system/sw/share/icons/Adwaita/16x16/status/image-missing.png: Unrecognised image file format (gdk-pixbuf-error-quark, 3)
  27   │ Cannot upload crash dump: cannot exec /usr/bin/wget
  28   │
  29   │ Unexpected crash report id length
  30   │ Failed to get crash dump id.
  31   │ Report Id:
```
**Notify maintainers**

**Metadata**
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
``` 
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.119, NixOS, 20.09.4204.76ed24ceab9 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.11`
 - channels(skandix): `"home-manager-20.09, nixos-hardware"`
 - channels(root): `"home-manager-20.09, nixos-20.09.4204.76ed24ceab9, nixos-hardware"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/124965
