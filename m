From: "Stunkymonkey" <Stunkymonkey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nautilus-python not loading python-extension
Date: Mon, 07 Jun 2021 14:26:09 +0000
Message-ID: <126074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126074
X-GitHub-Login: Stunkymonkey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
`nautilus-python` does not load python-extension of nautilus to display a context menu entry.

**To Reproduce**
Steps to reproduce the behavior:
1. install `gnomeExtensions.nautilus-open-any-terminal` from https://github.com/Stunkymonkey/nixpkgs/commit/da1610bc483fab3ba79e47b91746b5013a4d858c
2. restart nautilus
3. no context menu is shown

**Expected behavior**
a new context menu entry, that could open e.g. `alacritty`

**Additional context**
Maybe I am doing something wrong. I am pretty new to `nix`. Maybe you could help 

**Notify maintainers**
i guess @hedning, @dasj19, @maxeaubrey

**Metadata**
```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.12.4, NixOS, 21.05.804.5de44c15758 (Okapi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3.12`
 - channels(user): `""`
 - channels(root): `"nixos-21.05.804.5de44c15758, nixos-unstable-21.05pre277486.f5e8bdd07d1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

Maintainer information:
```yaml
# a list of nixos modules affected by the problem
module: gnomeExtensions.nautilus-open-any-terminal
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/126074
