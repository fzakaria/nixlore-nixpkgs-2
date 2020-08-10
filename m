From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Kdenlive Bug reporting instructions don't work
Date: Mon, 10 Aug 2020 02:17:59 +0000
Message-ID: <95027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95027
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
Kdenlive crashes and i want to report a bug, but their instructions don't work on NixOS.

**To Reproduce**
Steps to reproduce the behavior:
1. open https://userbase.kde.org/Kdenlive/Manual/BugReporting
2. see _How to get useful crash information (backtrace)_

> Otherwise, from a terminal, type:
> ```
> gdb kdenlive
> run
> ```
> Kdenlive will start, then you can trigger the bug. When Kdenlive crashes, go to your terminal window and type:
> `thread apply all bt`

but nothing happens
```
[davidak@gaming:~]$ gdb kdenlive
GNU gdb (GDB) 8.3.1
Copyright (C) 2019 Free Software Foundation, Inc.
License GPLv3+: GNU GPL version 3 or later <http://gnu.org/licenses/gpl.html>
This is free software: you are free to change and redistribute it.
There is NO WARRANTY, to the extent permitted by law.
Type "show copying" and "show warranty" for details.
This GDB was configured as "x86_64-unknown-linux-gnu".
Type "show configuration" for configuration details.
For bug reporting instructions, please see:
<http://www.gnu.org/software/gdb/bugs/>.
Find the GDB manual and other documentation resources online at:
    <http://www.gnu.org/software/gdb/documentation/>.

For help, type "help".
Type "apropos word" to search for commands related to "word"...
"/run/current-system/sw/bin/kdenlive": not in executable format: file format not recognized
(gdb) run
Starting program:  
No executable file specified.
Use the "file" or "exec-file" command.
(gdb) 
```
the packages kdenlive-dbg and libmlt-dbg does not exists

**Expected behavior**
being able to report a bug

**Additional context**
I'm using Pantheon desktop and Kdenlive from unstable.

**Notify maintainers**

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 5.7.10, NixOS, 20.03.2668.7c85b915892 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(root): `"home-manager-20.03, nixos-20.03.2668.7c85b915892, nixos-hardware, nixos-unstable-20.09pre236419.a45f68ccac4"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: kdenlive
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/95027
