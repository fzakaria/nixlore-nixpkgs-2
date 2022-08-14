From: "dio-rz" <dio-rz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: JupyterLab build fail
Date: Sun, 14 Aug 2022 18:55:16 +0000
Message-ID: <186694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186694
X-GitHub-Login: dio-rz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:

I have this in my home-manager config packages, and the build only fails if jupyterlab is uncommented.
```
    (python3.withPackages (packages: with packages; 
      [
        jupyterlab
        pandas
        numpy
        pycryptodome
      ])
    )
```
### Build log

[Logs](https://gist.github.com/Wisehh/52bc2c5320b4b69a573bec1c8c4275cc)

### Notify maintainers

@zimbatm
@costrouc

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.56, NixOS, 22.11 (Raccoon), 22.11.20220729.2a93ea1`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.10.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/186694
