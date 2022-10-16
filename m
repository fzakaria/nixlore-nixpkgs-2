From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pidgin-sipe fails to build in nixpkgs-unstable
Date: Sun, 16 Oct 2022 10:10:05 +0000
Message-ID: <196257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196257
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. `git checkout nixpkgs-unstable`  # tested at 31d567846255e122846548255101980162bbf641
2. `nix-build -A pidgin-sipe`

### Build log
```
In file included from /nix/store/dahsdlclq07r1zf1a44n43ay0r7jdg8k-pidgin-2.14.10/include/libpurple/dbus-server.h:54,
                 from purple-dbus.h:33,
                 from purple-dbus-bindings.c:29:
/nix/store/dahsdlclq07r1zf1a44n43ay0r7jdg8k-pidgin-2.14.10/include/libpurple/dbus-bindings.h:32:10: fatal error: dbus/dbus-glib-lowlevel.h: No such file or directory
   32 | #include <dbus/dbus-glib-lowlevel.h>
      |          ^~~~~~~~~~~~~~~~~~~~~~~~~~~
compilation terminated.
```
### Additional context
* pidgin-sipe builds fine in nixos-22.05.
* pidgin-sipe doesn't seem well maintained -- very little activity in https://sourceforge.net/projects/sipe/ AFAICT. I'm not sure what the alternatives are.

### Notify maintainers

There's no listed maintainers for pidgin-sipe (nor pidgin).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/196257
