From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME 41 starts in X11 by default
Date: Mon, 25 Oct 2021 18:42:54 +0000
Message-ID: <142882@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/142882
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When logging in from GDM, with "GNOME" selected in the WM dropdown menu, it still starts in X11. Only when logging out and back in does it start in Wayland mode as it normally should.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Start up computer
2. Have "GNOME" selected in the cog menu
3. Log in
4. Check "Preferences > About"

### Expected behavior
GNOME should start in Wayland mode, as it did back on GNOME 40.

### Notify maintainers
@jtojnar 

### Metadata
```console
[mihai@io:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.0-rc6, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - nixpkgs: `/etc/nix/inputs/nixpkgs`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module: gnome
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/142882
