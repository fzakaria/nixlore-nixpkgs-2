From: "thiagowfx" <thiagowfx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: tools/misc/fpp package is missing manpage
Date: Fri, 11 Feb 2022 02:25:42 +0000
Message-ID: <159114@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159114
X-GitHub-Login: thiagowfx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
https://github.com/NixOS/nixpkgs/blob/nixos-21.11/pkgs/tools/misc/fpp/default.nix is missing the man page.

### Steps To Reproduce
Steps to reproduce the behavior:
```
$ nix-env -i fpp
$ man fpp
No manual entry for fpp
```
### Expected behavior
The manual page should be installed. For example, check out the Arch Linux package that does so: https://aur.archlinux.org/cgit/aur.git/tree/PKGBUILD?h=fpp-git

### Additional context
man page is here: https://github.com/facebook/PathPicker/blob/main/debian/usr/share/man/man1/fpp.1

### Notify maintainers

cc @r-ryantm

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
% nix-shell -p nix-info --run "nix-info -m"
 - system: `"aarch64-darwin"`
 - host os: `Darwin 21.3.0, macOS 12.2`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.6.0`
 - channels(root): `"nixpkgs"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159114
