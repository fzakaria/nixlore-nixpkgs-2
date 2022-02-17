From: "emberdart" <emberdart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mysql-workbench: error: pynacl-1.4.0 not supported for interpreter python2.7
Date: Thu, 17 Feb 2022 11:36:49 +0000
Message-ID: <160455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/160455
X-GitHub-Login: emberdart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error when trying to install/run mysql-workbench:
```
error: pynacl-1.4.0 not supported for interpreter python2.7
```

### Steps To Reproduce
Steps to reproduce the behavior:
1. Either add to system packages or use nix-shell -p mysql-workbench
2. Error shown


### Expected behavior
MySQL Workbench installed

### Notify maintainers
Not sure if @gebner or @r-ryantm or someone else?

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.21-hardened1, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.16`
 - channels(root): `"nixos-21.11.336020.2128d0aa28e, unstable-21.11pre306621.439b1605227, nixpkgs-20.09"`
 - channels(dwd): `"unstable-21.11pre306621.439b1605227, home-manager"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/160455
