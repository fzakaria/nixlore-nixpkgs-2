From: "matthewadie" <matthewadie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: manuskript missing menu entry
Date: Sun, 26 Mar 2023 14:18:28 +0000
Message-ID: <223253@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223253
X-GitHub-Login: matthewadie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

NixOS 22.11

After installing manuskript (version 0.14.0) via the NixOS configuration no menu item is created. Manuskript will run from the command line, but the menu item is missing, and there is no link to a manuskript .desktop file in /run/current-system/sw/share/applications

Manuskipt is the only package that I've installed that is missing the menu item.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Add pkgs.manuskript to configuration.nix
2. Run sudo nixos-rebuild switch
3. No Menu item is created for manuskript

### Expected behavior
A menu item should be created

### Additional context

The .desktop file exists and is located here:

/nix/store/0z3czng2zf5dyryhh3lxrvw2fhkfrfjb-manuskript-0.14.0/resources/ch.theologeek.Manuskript.desktop

Not sure if it matters but the file located in a folder named "resources" where as for most app  the file is located in an "applications" folder..

### Notify maintainers

meta-mainainers is empty -- the last maintainer removed themselves because they no longer use the application

### Metadata

these 3 paths will be fetched (0.63 MiB download, 9.25 MiB unpacked):
  /nix/store/m6pqvzyprlr073z4v2q59wdi7ga8g5qd-file-5.43
  /nix/store/qy5mvspgxdrpcmzyv7rgwfzhb5mqj31q-gnumake-4.3
  /nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux
copying path '/nix/store/m6pqvzyprlr073z4v2q59wdi7ga8g5qd-file-5.43' from 'https://cache.nixos.org'...
copying path '/nix/store/qy5mvspgxdrpcmzyv7rgwfzhb5mqj31q-gnumake-4.3' from 'https://cache.nixos.org'...
copying path '/nix/store/vy1gljyx0hx57bjnsyj05g3xw1bm2v6m-stdenv-linux' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.104, NixOS, 22.11 (Raccoon), 22.11.3333.83607dae4e0`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(m80): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/223253
