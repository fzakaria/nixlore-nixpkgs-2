From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: `cudaPackages.cudnn` is currently failing to evaluate
Date: Sat, 27 Aug 2022 01:24:37 +0000
Message-ID: <188447@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/188447
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Broken by https://github.com/NixOS/nixpkgs/pull/182953.

### Steps to reproduce
Checkout master after cb704bf922aac3032a8bd98d73d708197fa661d9 and run `nix-build -A cudaPackages.cudnn --show-trace`.

## Technical details

```
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.47, NixOS, 22.05 (Quokka), 22.05.1105.f91f4c0fb60`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nix-ld, nixos-22.05-small"`
 - channels(skainswo): `"home-manager, nixpkgs-unstable-22.05pre343295.adf7f03d3bf"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/188447
