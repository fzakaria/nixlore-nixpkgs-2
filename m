From: "asbachb" <asbachb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: pacman: package does not contain makepkg.conf
Date: Tue, 16 Jun 2020 23:26:37 +0000
Message-ID: <90650@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90650
X-GitHub-Login: asbachb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`makepkg` cannot be run due missing `makepkg.conf`.

**To Reproduce**
Steps to reproduce the behavior:
```
 ✘ asbachb@nixos  ~/dev/src/aur/jenkins-lts   master ●  nix-shell -p pacman
[nix-shell:~/dev/src/aur/jenkins-lts]$ makepkg
==> ERROR: /etc/makepkg.conf not found.
    Aborting...
```

**Expected behavior**
Should make a package.

**Notify maintainers**
@mt-caret 

**Metadata**
```
 ✘ asbachb@nixos  ~/dev/src/aur/jenkins-lts   master ●  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.4.46, NixOS, 20.03.2157.db31e48c5c8 (Markhor)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.6`
 - channels(asbachb): `""`
 - channels(root): `"nixos-20.03.2157.db31e48c5c8, nixos-unstable-20.09pre228204.467ce5a9f45"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
attribute: pkgs.pacman
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/90650
