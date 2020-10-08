From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Pantheon: "Something has gone wrong." (cannot login)
Date: Thu, 08 Oct 2020 11:23:26 +0000
Message-ID: <100030@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100030
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
When i login, i see this screen:

![signal-2020-10-08-123336](https://user-images.githubusercontent.com/91113/95448535-c9623180-0963-11eb-8782-8706207bad8d.jpeg)

It worked on the 5. try!

**To Reproduce**
Steps to reproduce the behavior:
1. i upgraded to 20.09, rebootet the system, had no issue logging in, shutdown, start, login, error

here is the full log: https://gist.github.com/davidak/38ff607c742a4fcdd891f4003c1ebed8

this might be relevant:

```
Oct 08 12:33:03 gaming gnome-session-c[1856]: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-Q9LpfR32fk: Connection refused
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: radeonsi
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open radeonsi (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: radeonsi
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: MESA-LOADER: failed to open swrast (search paths /run/opengl-driver/lib/dri)
Oct 08 12:33:03 gaming gnome-session[1862]: libGL error: failed to load driver: swrast
Oct 08 12:33:03 gaming gnome-session[1862]: X Error of failed request:  GLXBadContext
Oct 08 12:33:03 gaming gnome-session[1862]:   Major opcode of failed request:  152 (GLX)
Oct 08 12:33:03 gaming gnome-session[1862]:   Minor opcode of failed request:  6 (X_GLXIsDirect)
Oct 08 12:33:03 gaming gnome-session[1862]:   Serial number of failed request:  42
Oct 08 12:33:03 gaming gnome-session[1862]:   Current serial number in output stream:  41
Oct 08 12:33:03 gaming gnome-session[1856]: gnome-session-check-accelerated: GL Helper exited with code 256
Oct 08 12:33:03 gaming gnome-session-c[1863]: Couldn't connect to accessibility bus: Failed to connect to socket /tmp/dbus-Q9LpfR32fk: Connection refused
Oct 08 12:33:03 gaming gnome-session[1817]: gnome-session-binary[1817]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-session-x11@pantheon.target not found.
Oct 08 12:33:03 gaming gnome-session-binary[1817]: WARNING: Falling back to non-systemd startup procedure due to error: GDBus.Error:org.freedesktop.systemd1.NoSuchUnit: Unit gnome-session-x11@pantheon.target not found.
Oct 08 12:33:03 gaming gnome-session[1817]: gnome-session-binary[1817]: WARNING: Could not parse desktop file pantheon-orca-autostart.desktop or it references a not found TryExec binary
Oct 08 12:33:03 gaming gnome-session-binary[1817]: WARNING: Could not parse desktop file pantheon-orca-autostart.desktop or it references a not found TryExec binary
Oct 08 12:33:03 gaming default-elementary-dockitems.desktop[1891]: Plank Dockitems already instantiated
```

**Expected behavior**
login without error

**Additional context**
i never had a similar issue on this device (https://codeberg.org/davidak/webseite/src/commit/3990024d9039cb3098134614d97bebb6abbea42f/pages/uses.md#user-content-workstation)

using latest mainline kernel and 

config.: https://codeberg.org/davidak/nixos-config/src/commit/91dd835853d8754599ddfa58a5b36c7000dbe688/machines/gaming/configuration.nix

**Notify maintainers**
@worldofpeace 

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.8.13, NixOS, 20.09beta992.7badbf18c45 (Nightingale)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.7`
 - channels(root): `"home-manager-20.09, nixos-20.09beta992.7badbf18c45, nixos-hardware, nixos-unstable-21.03pre244932.84d74ae9c9c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/100030
