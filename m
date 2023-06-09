From: "uzytkownik" <uzytkownik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: home-manager stopped working after last upgrade (file 'home-manager/home-manager/home-manager.nix' was not found in the Nix search path)
Date: Fri, 09 Jun 2023 22:54:40 +0000
Message-ID: <236940@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236940
X-GitHub-Login: uzytkownik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
home-manager stopped working after last upgrade

### Steps To Reproduce
1. Have home-manager in environment.systemPackages
2. Update

### Expected behavior
Home manager continues to work

### Actual behavior
```
$ home-manager switch
error: file 'home-manager/home-manager/home-manager.nix' was not found in the Nix search path (add it using $NIX_PATH or -I)

       at «none»:0: (source not available)

```

### Notify maintainers
@AndersonTorres 

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.31, NixOS, 23.11 (Tapir), 23.11pre492895.a64b73e07d4`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.15.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/236940
