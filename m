From: "Janik-Haag" <Janik-Haag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: volatility
Date: Thu, 18 May 2023 09:49:06 +0000
Message-ID: <232584@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/232584
X-GitHub-Login: Janik-Haag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce

Steps to reproduce the behavior:

- 0. enable unfree and insecure
- 1. build *volatility*

### Build log
```
nix-shell -p volatility        
error: distorm3-3.5.2 not supported for interpreter python2.7
```
### Additional context
volatility needes python 2.7 (hence enabling insecure) and distorm3-3.5.2 only works with python 3.5 and upwards.

### Notify maintainers

@bosu

### Metadata

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 6.1.28, NixOS, 23.05 (Stoat), 23.05.20230515.17a6895`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.13.3`
 - channels(janik): `"nixos, unstable"`
 - nixpkgs: `/nix/store/lwnb4h8p9zk5g7mayxxjdhryax3g40ak-source
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/232584
