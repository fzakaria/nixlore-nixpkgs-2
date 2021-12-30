From: "jsravn" <jsravn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: google-chrome-stable hangs at startup in gnome due to gnome-keyring
Date: Thu, 30 Dec 2021 06:20:58 +0000
Message-ID: <152645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152645
X-GitHub-Login: jsravn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
When using Gnome, google-chrome-stable randomly hangs at startup. Using the flag `--password-store=basic` makes chrome always start up successfully.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install Gnome
2. Run google-chrome-stable (possibly with a google login/profile)
3. Observe a hang

### Expected behavior
It should always start up. I first noticed this behavior in 21.05, had no issues in 20.09. Took me a while to figure out what was causing it.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Seems to be reported elsewhere, such as here: https://bbs.archlinux.org/viewtopic.php?id=270871

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.11, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"home-manager-21.11, nixos-21.11.334921.8588b14a397, nixos-unstable-22.05pre341453.ac169ec6371, nixpkgs-unstable-22.05pre340506.5c37ad87222"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/152645
