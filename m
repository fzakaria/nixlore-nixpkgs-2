From: "JonBoyleCoding" <JonBoyleCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `teams` missing icon on KDE
Date: Mon, 17 Apr 2023 22:54:03 +0000
Message-ID: <226729@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226729
X-GitHub-Login: JonBoyleCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

On KDE the icon for `teams` is not being loaded in the launcher. I presume it's related to the closed PR https://github.com/NixOS/nixpkgs/pull/182111, but I don't see any other effort to fix the issue (if I'm wrong I'm happy to close the issue).

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install `teams` with a kde desktop and view in the launcher

### Expected behavior
Icon to be display in the launcher.

### Screenshots
![image](https://user-images.githubusercontent.com/630329/232626984-094d35ce-2caa-4294-a724-9e44c8b1063e.png)

### Notify maintainers

@liff @tricktron

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.106, NixOS, 22.11 (Raccoon), 22.11.3689.fda0d99c2cb`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11"`
 - channels(myusername): `"home-manager-22.11.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226729
