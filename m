From: "SaintRyoh" <SaintRyoh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: AzureDataStudio Crashes when saving or opening files
Date: Sun, 13 Feb 2022 01:18:09 +0000
Message-ID: <159706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/159706
X-GitHub-Login: SaintRyoh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
I'm using azuredatastudio 1.33.1. The Application will terminate whenever I try to open a file.

### Steps To Reproduce
Steps to reproduce the behavior:
1. be using nixos, and a window manager. (not a desktop environment)
2. install azuredatastudio with "nix-env -iA azuredatastudio"
3. Attempt to save or upload a document.

### Expected behavior
A dialog will pop up asking where to save/open the file.

### Actual behavior
Program terminates

### Screenshots
If applicable, add screenshots to help explain your problem.

### Notify maintainers

@avdv

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.16.2, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.335526.6c4b9f1a2fd, nixos-unstable-22.05pre349657.5bb20f9dc70"`
 - channels(matt): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/159706
