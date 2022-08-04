From: "vpfeiffer" <vpfeiffer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: superTux error while loading shared libraries: libSM.so.6
Date: Thu, 04 Aug 2022 00:07:54 +0000
Message-ID: <185076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/185076
X-GitHub-Login: vpfeiffer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Unable to run superTux on NixOS. A shared object file appears to be missing.

### Steps To Reproduce
Steps to reproduce the behavior:
1. `nix shell nixpkgs#superTux`
2. `supertux2`
    Output: `supertux2: error while loading shared libraries: libSM.so.6: cannot open shared object file: No such file or directory`

### Expected behavior
The superTux game is expected to launch and be playable.

### Screenshots
N/A

### Additional context

### Notify maintainers
@pSub 

### Metadata
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.95, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4`
 - channels(root): `"nixos-21.11, nixos-unstable"`
 - channels(violetp): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/185076
