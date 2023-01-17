From: "RTUnreal" <RTUnreal@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `python*Packages.jedi-language-server` is missing `lsprotocol`
Date: Tue, 17 Jan 2023 10:14:55 +0000
Message-ID: <211215@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211215
X-GitHub-Login: RTUnreal
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. build `python*Packages.jedi-language-server`

### Build log
https://gist.github.com/RTUnreal/113368ce35c7e11aa4f4e907e029feb6

### Additional context
I was trying to use this ls in vscodium with the ms-python.python extension and it failed to build

### Notify maintainers
@doronbehar 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[root@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.86, NixOS, 22.11 (Raccoon), 22.11.1629.2f9fd351ec3`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixosUnstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/211215
