From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nextcloud-client 3.6.2 segfault
Date: Sun, 27 Nov 2022 18:54:39 +0000
Message-ID: <203322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/203322
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

When trying to start nextcloud client without arguments, it simply segfaults.

### Steps To Reproduce

1. Install `nextcloud-client` v 3.6.2
2. Run `nextcloud`

### Expected behavior

The client should start

### Screenshots
If applicable, add screenshots to help explain your problem.

### Additional context

```
Nextcloud version 3.6.2git
Git revision 2a703f26b7f77451ad157fcaa215d7e99a4b4015
Using Qt 5.15.3, built against Qt 5.15.3
Using Qt platform plugin 'xcb'
Using 'OpenSSL 1.1.1s  1 Nov 2022'
Running on NixOS 22.05 (Quokka), x86_64
```

It says it makes a dump, but not where to find it

### Notify maintainers

@kranzes @SuperSandro2000

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.

```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.79, NixOS, 22.05 (Quokka), 22.05.4274.cf63ade6f74`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/203322
