From: "Jayman2000" <Jayman2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `chocolateDoom` lacks man pages
Date: Sat, 03 Sep 2022 18:44:52 +0000
Message-ID: <189632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189632
X-GitHub-Login: Jayman2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
[The upstream Chocolate Doom project provides man pages](https://github.com/chocolate-doom/chocolate-doom/tree/master/man), but the `chocolateDoom` package doesn’t install them.

### Steps To Reproduce
1. `nix-shell -p chocolateDoom.all`
2. `man chocolate-doom`

### Expected behavior
A man page that was generated from [this template](https://github.com/chocolate-doom/chocolate-doom/blob/chocolate-doom-3.0.1/man/doom.template) appears.

### Screenshots
`No manual entry for chocolate-doom`

### Notify maintainers

@MP2E
### Metadata
```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.64, NixOS, 22.05 (Quokka), 22.05.2889.67e45078141`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos-22.05"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

$
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189632
