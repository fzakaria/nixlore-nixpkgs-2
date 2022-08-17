From: "prehonor" <prehonor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: error: '__config' file not found and __functional_base with <angled> include; use "quotes" instead and no template named 'unary_function'; did you mean 'binary_function'?
Date: Wed, 17 Aug 2022 12:16:58 +0000
Message-ID: <187111@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187111
X-GitHub-Login: prehonor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
A clear and concise description of what the bug is.

### Steps To Reproduce
Steps to reproduce the behavior:
1. use nix-shell  env.nix :https://pastebin.com/NriZqB6R
2. build and install smokegen (https://github.com/commonqt/smokegen) it works well.
3. build smokeqt https://github.com/commonqt/smokeqt . I got errors https://pastebin.com/Xm4kkjEV

### Expected behavior
build smokeqt successfully with qt and clang provided by nixos.

### Screenshots
No

### Additional context
NO

### Notify maintainers

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.58, NixOS, 22.05 (Quokka), 22.05.2134.e43cf174846`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"home-manager-22.05.tar.gz, nixos-22.05"`
 - channels(prehonor): `"home-manager-22.05.tar.gz"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/187111
