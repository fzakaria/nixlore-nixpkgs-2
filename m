From: "MasterMind2k" <MasterMind2k@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS channels very slow on IPv6 network
Date: Sun, 19 Feb 2023 12:10:21 +0000
Message-ID: <217137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217137
X-GitHub-Login: MasterMind2k
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Use of https://channels.nixos.org/nixos-unstable via IPv6 is slow or not working.

### Steps to reproduce
curl -6 https://channels.nixos.org/nixos-unstable

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```
$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.11, NixOS, 23.05 (Stoat), 23.05pre453471.e5530aba13c`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.2`
 - channels(root): `"nixos"`
 - channels(<user>): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/217137
