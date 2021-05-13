From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xmind: crash
Date: Thu, 13 May 2021 23:18:57 +0000
Message-ID: <122916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122916
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
it does not start

```
[davidak@gaming:~]$ nix run nixpkgs.xmind
[4 built, 1 copied (681.5 MiB), 417.8 MiB DL]

[davidak@gaming:~]$ XMind 

(XMind:5121): Gtk-WARNING **: 13:12:06.594: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.594: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.594: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.594: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.595: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.596: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.597: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.597: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.597: Unable to locate theme engine in module_path: "murrine",

(XMind:5121): Gtk-WARNING **: 13:12:06.597: Unable to locate theme engine in module_path: "murrine",

(java:5124): Gtk-ERROR **: 13:12:06.772: GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported
```

**To Reproduce**
Steps to reproduce the behavior:
`nix run nixpkgs.xmind -c XMind`

**Expected behavior**
no crash

**Additional context**
i don't care about the program since it seem not to be free software anymore

**Notify maintainers**
@michalrus @ma27

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.2, NixOS, 21.05pre288911.65d6153aec8 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.10`
 - channels(root): `"home-manager, nixos-21.05pre288911.65d6153aec8, nixos-hardware, nixos-unstable-21.05pre288911.65d6153aec8"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/122916
