From: "mhwombat" <mhwombat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: gcolor3 not working on wayland
Date: Fri, 19 Nov 2021 20:36:27 +0000
Message-ID: <146670@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146670
X-GitHub-Login: mhwombat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

According to [the release notes](https://gitlab.gnome.org/World/gcolor3/-/releases/v2.4.0), gcolor3 v2.4.0 works on wayland. However, I installed it on NixOS, and when I ran it under sway+wayland, it didn't work. Perhaps it wasn't compiled with wayland support?

### Steps To Reproduce
Steps to reproduce the behavior:
1. Invoke gcolor3.
2. Click on the eyedropper.
3. Click anywhere on the screen. Nothing happens.

### Expected behavior
I expect the box next to the eyedropper to be updated with the hex code for the colour that was clicked on.

### Screenshots
Not applicable.

### Additional context
```
$ gcolor3 -version
gcolor3 2.4.0
```
### Notify maintainers
@jtojnar 

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.5pre20211007_844dd90`
 - channels(amy): `""`
 - channels(root): `"nixos-21.11pre332033.715f6341195"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute: gcolor3
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146670
