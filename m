From: "Isomorph70" <Isomorph70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: foomatic-db-engine missing database
Date: Wed, 07 Jun 2023 13:09:31 +0000
Message-ID: <236450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236450
X-GitHub-Login: Isomorph70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Error because the foomatic database is not installed.

### Steps To Reproduce
Steps to reproduce the behavior:
```console
$ nix-shell -p foomatic-db-engine
[nix-shell:~]$ foomatic-searchprinter Phaser
No Foomatic database present!
```

### Expected behavior
Anything but "No Foomatic database present"

### Additional context
Trying to get an old laser printer to work, and want to use foomatic-ppd-to-xml, to remake a new ppd from an old ppd.
But it don't work without a database. 

### Notify maintainers
@Yarny0 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[shs@cynix:~]$  nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11pre491650.7409480d5c8`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236450
