From: "jhackenberg" <jhackenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Snipe-IT: barcode generation fails due to missing directory
Date: Wed, 17 Aug 2022 22:08:56 +0000
Message-ID: <187179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187179
X-GitHub-Login: jhackenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Snipe-IT needs the directory public/uploads/barcodes/ in order to generate barcodes and QR codes for asset labels. This directory should be created during installation, but isn't. Creating this directory manually fixes the problem.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Setup a Snipe-IT instance.
2. Add an asset.
3. Generate an asset label.

### Expected behavior
The directory (public/uploads/barcodes/) should exist and have the same content as in the Snipe-IT GitHub repository.

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context
Add any other context about the problem here.

### Notify maintainers

@yayayayaka

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.88, NixOS, 22.05 (Quokka), 22.05.2473.cfabaa15e98`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05-small"`
 - channels(helmholtzschule): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187179
