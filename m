From: "rkjnsn" <rkjnsn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Redshift tray applet has no icon in Xfce
Date: Wed, 17 Nov 2021 21:58:40 +0000
Message-ID: <146435@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/146435
X-GitHub-Login: rkjnsn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Log into an Xfce session. (I have not tested other environments, so this may reproduce elsewhere, as well.)
2. Install redshift. (I've tested installing both as a system package and as a user package.)
3. Launch redshift-gtk. (Tested both manually and via the home-manager service.)
4. Observe that a blank space appears in the tray. Clicking it shows the redshift menu, which works, but there is no indicator icon.

### Expected behavior
The tray applet should have an indicator icon showing whether redshift is currently enabled.

### Screenshots
![Screenshot_2021-11-17_13-13-09-cropped](https://user-images.githubusercontent.com/7364197/142285002-89103678-1334-494e-b760-397e31f47c3b.png)

### Additional information
I also tried installed the package from the unstable channel under my user, with the same result.

### Notify maintainers

@yegortimoshenko @globin

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[rkjnsn@rkjnsn-laptop-nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.79, NixOS, 21.05.4116.46251a79f75 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.05, nixos-21.05.4116.46251a79f75"`
 - channels(rkjnsn): `"nixos-unstable-21.11pre331460.931ab058daa"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```
Maintainer information:
```yaml
# a list of nixpkgs attributes affected by the problem
attribute:
# a list of nixos modules affected by the problem
module:
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/146435
