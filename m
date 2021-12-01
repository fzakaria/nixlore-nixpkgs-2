From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: geogebra6: installation fails because Electron 6.1.12 is EOL
Date: Wed, 01 Dec 2021 12:40:28 +0000
Message-ID: <148141@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/148141
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Installing `geogebra6` fails with the message:
```console
$ nix-env -iA nixos.geogebra6
installing 'geogebra-6-0-644-0'
error: Package ‘electron-6.1.12’ in /nix/store/rlqpx3sdah40hz61v2yi8z7kwarr5ada-nixos-21.11.333823.96b4157790f/nixos/pkgs/development/tools/electron/generic.nix:25 is marked as insecure, refusing to evaluate.


Known issues:
 - Electron version 6.1.12 is EOL
[...]
```
### Steps To Reproduce
```console
$ nix-env -iA nixos.geogebra6
```
### Expected behavior
Geogebra 6 gets installed.

### Notify maintainers
@voidless, @sikmir

### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.81, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(alexey): `""`
 - channels(root): `"nixos-21.11.333823.96b4157790f"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
  geogebra6
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/148141
