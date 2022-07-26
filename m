From: "GlassGhost" <GlassGhost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: qpaeq error connecting to pulseaudio
Date: Tue, 26 Jul 2022 17:30:37 +0000
Message-ID: <183000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/183000
X-GitHub-Login: GlassGhost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### The bug & Steps To Reproduce

added qpaeq to config.nix and did rebuild switch
the icon shows up in the gnome3 apps list, but when you click it nothing happens.
I went ahead and tried to run it from the shell and got:
```
owner@nixos:~]$ qpaeq
Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
There was an error connecting to pulseaudio, please make sure you have the pulseaudio dbus module loaded, exiting...
```
### Expected behavior
Gui for audio equalizer should show up for the user

### Notify maintainers

### Metadata
```console
[owner@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.18.12, NixOS, 22.05 (Quokka), 22.05.1806.e732e1fdbf7`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/183000
