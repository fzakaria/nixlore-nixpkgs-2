From: "MikiVanousek" <MikiVanousek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Audacity fails: cannot write to `/run/user/1000`
Date: Sun, 19 Mar 2023 10:04:51 +0000
Message-ID: <221992@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221992
X-GitHub-Login: MikiVanousek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Describe the bug
Audacity fails to import audio

### Steps To Reproduce
Steps to reproduce the behavior:
1. Install the newest version of audacity from `nixos-unstable` or `nixos-22.11`
2. Try to import audio
3. Get the following error message:

![image](https://user-images.githubusercontent.com/33402194/226168116-0d7e562f-010b-4dc5-8127-3a0a70c65ecf.png)

### Notify maintainers

@lheckemann @veprbl @wegank

### Metadata
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.102, NixOS, 22.11 (Raccoon), 22.11.3196.cd34d6ed7ba`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.11.1`
 - channels(miki): `""`
 - channels(root): `"nixos-22.11, nixos-unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/221992
