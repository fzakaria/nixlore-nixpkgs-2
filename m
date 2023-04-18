From: "saikatdas0790" <saikatdas0790@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: BROKEN PACKAGE: Bottles doesn't start at all after the last update
Date: Tue, 18 Apr 2023 03:36:12 +0000
Message-ID: <226766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226766
X-GitHub-Login: saikatdas0790
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Bottles gets stuck on the "Starting up" screen showing the "Downloading ~20kb of packages" message.

### Steps To Reproduce
Steps to reproduce the behavior:
1. Open bottles
2. See the error message

### Expected behavior
Bottles would start

### Screenshots
![image](https://user-images.githubusercontent.com/7412443/232663954-4efae8b7-84b9-4f67-ad4e-f520f0b7dbb7.png)

### Additional context
Additionally an earlier update broke the bottles listing screen. It would only let you have the "Library" tab active, but wouldn't let you click over to the "Bottles" listing screen. But you could still start the ".exe" file by double clicking it from a file explorer while having Bottles open in the background

### Notify maintainers
@psydvl @SuperSamus 


### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[saikat@nixos:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.24, NixOS, 23.05 (Stoat), 23.05pre474575.f00994e78cd`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos, nixos-22.11-22.11"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/226766
