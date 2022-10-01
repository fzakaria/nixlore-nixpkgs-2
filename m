From: "dufresnep" <dufresnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: usbimager: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Date: Sat, 01 Oct 2022 21:35:31 +0000
Message-ID: <193985@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/193985
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Settings schema 'org.gtk.Settings.FileChooser' is not installed
(worked if I enter manually the path of iso file in the text field)

### Steps To Reproduce
Steps to reproduce the behavior:
1. on Gnome version (22.05): nix-shell -p usbimager
2. usbimager
3. click the button "..." on the top-right
```console
[nix-shell:~]# usbimager

(usbimager:8829): Gtk-WARNING **: 17:33:10.071: Could not load a pixbuf from /org/gtk/libgtk/theme/Adwaita/assets/check-symbolic.svg.
This may indicate that pixbuf loaders or the mime database could not be found.

(usbimager:8829): GLib-GIO-ERROR **: 17:33:12.022: Settings schema 'org.gtk.Settings.FileChooser' is not installed
Trace/breakpoint trap (core dumped)
```
### Expected behavior
Was expecting a window to appears to select the file to be written to the usb drive

### Notify maintainers
@vdot0x23

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.70, NixOS, 22.05 (Quokka), 22.05.3373.13cbe534ebe`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - channels(paul): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/193985
