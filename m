From: "Krutonium" <Krutonium@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Unable to build gamescope
Date: Fri, 02 Sep 2022 14:01:06 +0000
Message-ID: <189464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/189464
X-GitHub-Login: Krutonium
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Steps To Reproduce
Steps to reproduce the behavior:
1. Attempt to install gamescope as seen here: https://github.com/Krutonium/My_Unified_NixOS_Config/blob/adadd3a3ec12201a08bf1f5c6a5ce2a0a17b72f9/packages/steam.nix

### Build log

[notbuilding.txt](https://github.com/NixOS/nixpkgs/files/9478436/notbuilding.txt)

### Additional context
It seems to be unable to locate either cmake or pkgconfig.

### Notify maintainers

@nrdxp

### Metadata
Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the result.
```console
[user@system:~]$ nix-shell -p nix-info --run "nix-info -m"
 - system: `"x86_64-linux"`
 - host os: `Linux 5.15.63, NixOS, 22.05 (Quokka), 22.05.20220901.b82ccaf`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.8.1`
 - channels(root): `"nixos"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`


```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/189464
