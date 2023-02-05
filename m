From: "rgrunbla" <rgrunbla@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: auto-multiple-choice seems broken
Date: Sun, 05 Feb 2023 10:19:40 +0000
Message-ID: <214724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214724
X-GitHub-Login: rgrunbla
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug

The auto-multiple-choice program does not start, on NixOS 22.11 :

```
$ auto-multiple-choice
Unknown action gui at /nix/store/xwx2q2052rg2nnpppwy60h2jg6y2181x-auto-multiple-choice-1.5.2/bin/.auto-multiple-choice-wrapped line 88.
$ nix-env -q auto-multiple-choice
auto-multiple-choice-1.5.2
```
Steps to reproduce the behavior:
1. Install auto-multiple-choice
2. Launch auto-multiple-choice
3. Observe that it's not really working

### Expected behavior
A clear and concise description of what you expected to happen.

### Notify maintainers

@thblt 

### Metadata

```console
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.90, NixOS, 22.11 (Raccoon), 22.11.2203.285b3ff0660`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - channels(remy): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214724
